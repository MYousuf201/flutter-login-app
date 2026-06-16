import 'package:hive_flutter/hive_flutter.dart';
import '../models/course.dart';

class LocalStorageService {
  static const String _boxName = 'app_cache';
  static const String _coursesKey = 'cached_courses';

  Future<Box> get _box async => await Hive.openBox(_boxName);

  Future<void> saveCourses(List<Course> courses) async {
    final box = await _box;
    final jsonList = courses.map((c) => c.toJson()).toList();
    await box.put(_coursesKey, jsonList);
  }

  Future<List<Course>?> loadCourses() async {
    final box = await _box;
    final data = box.get(_coursesKey);
    if (data == null) return null;
    return (data as List)
        .map((e) => Course.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<bool> hasCachedData() async {
    final box = await _box;
    return box.containsKey(_coursesKey);
  }

  Future<void> clearCache() async {
    final box = await _box;
    await box.delete(_coursesKey);
  }
}
