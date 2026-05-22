import 'package:flutter/material.dart';
import '../models/course.dart';
import '../services/course_service.dart';

/// State to represent the current state of the courses
enum CourseState { initial, loading, loaded, error }

/// Controller for managing courses state and API interactions
class CourseController with ChangeNotifier {
  final CourseService _courseService = CourseService();

  CourseState _state = CourseState.initial;
  List<Course> _courses = [];
  String _errorMessage = '';

  CourseState get state => _state;
  List<Course> get courses => _courses;
  String get errorMessage => _errorMessage;
  bool get isLoading => _state == CourseState.loading;

  /// Fetch all courses from the API
  Future<void> fetchCourses() async {
    _state = CourseState.loading;
    notifyListeners();

    try {
      _courses = await _courseService.fetchCourses();
      _state = CourseState.loaded;
      _errorMessage = '';
      notifyListeners();
    } catch (e) {
      _state = CourseState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Create a new course
  Future<bool> addCourse({required String title, required String body}) async {
    try {
      final newCourse = await _courseService.createCourse(
        title: title,
        body: body,
        userId: 1,
      );
      _courses.insert(0, newCourse);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Update an existing course
  Future<bool> updateCourse({
    required int courseId,
    required String title,
    required String body,
  }) async {
    try {
      final updatedCourse = await _courseService.updateCourse(
        courseId: courseId,
        title: title,
        body: body,
        userId: 1,
      );

      final index = _courses.indexWhere((c) => c.id == courseId);
      if (index != -1) {
        _courses[index] = updatedCourse;
      }
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Delete a course
  Future<bool> deleteCourse(int courseId) async {
    try {
      await _courseService.deleteCourse(courseId);
      _courses.removeWhere((c) => c.id == courseId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Clear error message
  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
