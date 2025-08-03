import 'dart:async';
import '../models/script.dart';
import '../models/video.dart';

class DatabaseService {
  Future<void> get database async { }

  Future<List<Script>> getAllScripts() async => [];

  Future<Script?> getScript(String id) async => null;

  Future<void> insertScript(Script script) async { }

  Future<void> updateScript(Script script) async { }

  Future<void> deleteScript(String id) async { }

  Future<List<Script>> searchScripts(String query) async => [];

  Future<List<VideoModel>> getAllVideos() async => [];

  Future<void> insertVideo(VideoModel video) async { }

  Future<void> deleteVideo(String id) async { }

  Future<void> close() async { }
}
