import '../models/course.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';

class CourseRepository {
  final ApiService _apiService;
  final LocalStorageService _localStorageService;

  CourseRepository({
    required ApiService apiService,
    required LocalStorageService localStorageService,
  })  : _apiService = apiService,
        _localStorageService = localStorageService;

  Future<List<Course>> fetchCourses() async {
    try {
      final courses = await _apiService.fetchCourses();
      await _localStorageService.saveCourses(courses);
      return courses;
    } catch (e) {
      final cached = await _localStorageService.loadCourses();
      if (cached != null && cached.isNotEmpty) {
        return cached;
      }
      rethrow;
    }
  }

  Future<Course> createCourse({
    required String title,
    required String body,
    required int userId,
  }) async {
    final course = await _apiService.createCourse(
      title: title,
      body: body,
      userId: userId,
    );
    await _syncLocalCache();
    return course;
  }

  Future<Course> updateCourse({
    required int courseId,
    required String title,
    required String body,
    required int userId,
  }) async {
    final course = await _apiService.updateCourse(
      courseId: courseId,
      title: title,
      body: body,
      userId: userId,
    );
    await _syncLocalCache();
    return course;
  }

  Future<void> deleteCourse(int courseId) async {
    await _apiService.deleteCourse(courseId);
    await _syncLocalCache();
  }

  Future<List<Course>?> tryLoadLocal() async {
    return await _localStorageService.loadCourses();
  }

  Future<void> _syncLocalCache() async {
    try {
      final courses = await _apiService.fetchCourses();
      await _localStorageService.saveCourses(courses);
    } catch (_) {}
  }
}
