import 'dart:async';
import '../models/script.dart';
import '../models/video.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  // Use in-memory lists for web
  final List<Script> _scripts = [];
  final List<VideoModel> _videos = [];

  Future<void> get database async {
    // No-op for web
  }

  Future<List<Script>> getAllScripts() async {
    return _scripts;
  }

  Future<Script?> getScript(String id) async {
    return _scripts.firstWhere((script) => script.id == id, orElse: () => null);
  }

  Future<void> insertScript(Script script) async {
    _scripts.add(script);
  }

  Future<void> updateScript(Script script) async {
    final index = _scripts.indexWhere((s) => s.id == script.id);
    if (index != -1) {
      _scripts[index] = script;
    }
  }

  Future<void> deleteScript(String id) async {
    _scripts.removeWhere((script) => script.id == id);
  }

  Future<List<Script>> searchScripts(String query) async {
    return _scripts
        .where((script) =>
            script.title.contains(query) || script.content.contains(query))
        .toList();
  }

  Future<List<VideoModel>> getAllVideos() async {
    return _videos;
  }

  Future<void> insertVideo(VideoModel video) async {
    _videos.add(video);
  }

  Future<void> deleteVideo(String id) async {
    _videos.removeWhere((video) => video.id == id);
  }

  Future<void> close() async {
    // No-op for web
  }
}
