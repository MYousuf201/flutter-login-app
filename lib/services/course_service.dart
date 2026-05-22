import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/course.dart';

/// Service class for handling all API calls related to courses
/// Uses JSONPlaceholder API for demonstration
class CourseService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';
  static const Duration timeout = Duration(seconds: 10);

  /// Fetch all courses from the API
  /// Returns a list of Course objects
  /// Throws an exception if the request fails
  Future<List<Course>> fetchCourses() async {
    try {
      final response = await http
          .get(Uri.parse(baseUrl))
          .timeout(
            timeout,
            onTimeout: () {
              throw Exception('Request timeout: Unable to fetch courses');
            },
          );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((item) => Course.fromJson(item)).toList();
      } else {
        throw Exception(
          'Failed to fetch courses: Server returned ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Fetch a single course by ID
  /// Returns a Course object
  /// Throws an exception if the request fails or course is not found
  Future<Course> fetchCourseById(int id) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/$id'))
          .timeout(
            timeout,
            onTimeout: () {
              throw Exception('Request timeout: Unable to fetch course');
            },
          );

      if (response.statusCode == 200) {
        return Course.fromJson(json.decode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Course not found');
      } else {
        throw Exception(
          'Failed to fetch course: Server returned ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Create a new course
  /// Takes title, body, and userId as parameters
  /// Returns the newly created Course object with ID from the server
  /// Throws an exception if the request fails
  Future<Course> createCourse({
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse(baseUrl),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'title': title, 'body': body, 'userId': userId}),
          )
          .timeout(
            timeout,
            onTimeout: () {
              throw Exception('Request timeout: Unable to create course');
            },
          );

      if (response.statusCode == 201) {
        return Course.fromJson(json.decode(response.body));
      } else {
        throw Exception(
          'Failed to create course: Server returned ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Update an existing course
  /// Takes courseId, title, body, and userId as parameters
  /// Returns the updated Course object
  /// Throws an exception if the request fails
  Future<Course> updateCourse({
    required int courseId,
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final response = await http
          .put(
            Uri.parse('$baseUrl/$courseId'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'id': courseId,
              'title': title,
              'body': body,
              'userId': userId,
            }),
          )
          .timeout(
            timeout,
            onTimeout: () {
              throw Exception('Request timeout: Unable to update course');
            },
          );

      if (response.statusCode == 200) {
        return Course.fromJson(json.decode(response.body));
      } else {
        throw Exception(
          'Failed to update course: Server returned ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Delete a course by ID
  /// Returns true if deletion was successful
  /// Throws an exception if the request fails
  Future<bool> deleteCourse(int courseId) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/$courseId'))
          .timeout(
            timeout,
            onTimeout: () {
              throw Exception('Request timeout: Unable to delete course');
            },
          );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception(
          'Failed to delete course: Server returned ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
