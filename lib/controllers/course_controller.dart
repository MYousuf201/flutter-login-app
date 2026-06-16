import 'package:flutter/material.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';

enum CourseState { initial, loading, loaded, error }

class CourseController with ChangeNotifier {
  final CourseRepository _repository;

  CourseState _state = CourseState.initial;
  List<Course> _courses = [];
  String _errorMessage = '';
  String _searchQuery = '';
  bool _isOffline = false;

  CourseController({required CourseRepository repository})
      : _repository = repository;

  CourseState get state => _state;
  List<Course> get courses => _courses;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get isOffline => _isOffline;
  bool get isLoading => _state == CourseState.loading;

  List<Course> get filteredCourses {
    if (_searchQuery.isEmpty) return _courses;
    final query = _searchQuery.toLowerCase();
    return _courses.where((c) {
      return c.title.toLowerCase().contains(query) ||
          c.body.toLowerCase().contains(query);
    }).toList();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> fetchCourses() async {
    _state = CourseState.loading;
    _isOffline = false;
    notifyListeners();

    try {
      _courses = await _repository.fetchCourses();
      _state = CourseState.loaded;
      _errorMessage = '';
      notifyListeners();
    } catch (e) {
      final cached = await _repository.tryLoadLocal();
      if (cached != null) {
        _courses = cached;
        _state = CourseState.loaded;
        _isOffline = true;
        notifyListeners();
        return;
      }
      _state = CourseState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<bool> addCourse({required String title, required String body}) async {
    final tempId = DateTime.now().millisecondsSinceEpoch;
    final tempCourse = Course(
      id: tempId,
      title: title,
      body: body,
      userId: 1,
    );
    _courses.insert(0, tempCourse);
    notifyListeners();

    try {
      final newCourse = await _repository.createCourse(
        title: title,
        body: body,
        userId: 1,
      );
      final index = _courses.indexWhere((c) => c.id == tempId);
      if (index != -1) {
        _courses[index] = newCourse;
      }
      notifyListeners();
      return true;
    } catch (e) {
      _courses.removeWhere((c) => c.id == tempId);
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCourse({
    required int courseId,
    required String title,
    required String body,
  }) async {
    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index == -1) return false;

    final original = _courses[index];
    _courses[index] = original.copyWith(title: title, body: body);
    notifyListeners();

    try {
      await _repository.updateCourse(
        courseId: courseId,
        title: title,
        body: body,
        userId: 1,
      );
      return true;
    } catch (e) {
      _courses[index] = original;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCourse(int courseId) async {
    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index == -1) return false;

    final removedCourse = _courses.removeAt(index);
    notifyListeners();

    try {
      await _repository.deleteCourse(courseId);
      return true;
    } catch (e) {
      _courses.insert(index, removedCourse);
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
