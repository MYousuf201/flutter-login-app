import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/course.dart';

class ApiService {
  static String baseUrl = 'http://localhost:3000/api';

  static const Duration timeout = Duration(seconds: 10);

  Future<List<Course>> fetchCourses() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/courses'))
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

  Future<Course> fetchCourseById(int id) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/courses/$id'))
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

  Future<Course> createCourse({
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/courses'),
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

  Future<Course> updateCourse({
    required int courseId,
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final response = await http
          .put(
            Uri.parse('$baseUrl/courses/$courseId'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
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

  Future<bool> deleteCourse(int courseId) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/courses/$courseId'))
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
