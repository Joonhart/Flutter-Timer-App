import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../shared/constants/app_constants.dart';
import '../../../features/sessions/models/session.dart';
import '../../../features/templates/models/template.dart';

class LocalStorageService {
  static LocalStorageService? _instance;
  static LocalStorageService get instance {
    _instance ??= LocalStorageService._();
    return _instance!;
  }

  LocalStorageService._();

  // 앱 문서 디렉토리 가져오기
  Future<Directory> get _appDocDir async {
    return await getApplicationDocumentsDirectory();
  }

  // 데이터 디렉토리 가져오기
  Future<Directory> get _dataDir async {
    final appDir = await _appDocDir;
    final dataDir = Directory('${appDir.path}/${AppConstants.dataDirectory}');
    if (!await dataDir.exists()) {
      await dataDir.create(recursive: true);
    }
    return dataDir;
  }

  // 내보내기 디렉토리 가져오기
  Future<Directory> get _exportsDir async {
    final appDir = await _appDocDir;
    final exportsDir =
        Directory('${appDir.path}/${AppConstants.exportsDirectory}');
    if (!await exportsDir.exists()) {
      await exportsDir.create(recursive: true);
    }
    return exportsDir;
  }

  // ========================
  // Sessions CRUD
  // ========================

  Future<void> saveSessions(List<Session> sessions) async {
    try {
      final dataDir = await _dataDir;
      final file = File('${dataDir.path}/${AppConstants.sessionsFileName}');

      final jsonData = sessions.map((s) => s.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonData));
    } catch (e) {
      throw Exception('세션 저장 실패: $e');
    }
  }

  Future<List<Session>> loadSessions() async {
    try {
      final dataDir = await _dataDir;
      final file = File('${dataDir.path}/${AppConstants.sessionsFileName}');

      if (!await file.exists()) return [];

      final jsonString = await file.readAsString();
      if (jsonString.isEmpty) return [];

      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => Session.fromJson(json)).toList();
    } catch (e) {
      print('세션 로드 실패: $e');
      return [];
    }
  }

  Future<void> addSession(Session session) async {
    final sessions = await loadSessions();
    sessions.add(session);
    await saveSessions(sessions);
  }

  Future<void> updateSession(Session updatedSession) async {
    final sessions = await loadSessions();
    final index = sessions.indexWhere((s) => s.id == updatedSession.id);
    if (index != -1) {
      sessions[index] = updatedSession;
      await saveSessions(sessions);
    }
  }

  Future<void> deleteSession(String sessionId) async {
    final sessions = await loadSessions();
    sessions.removeWhere((s) => s.id == sessionId);
    await saveSessions(sessions);
  }

  // ========================
  // Templates CRUD
  // ========================

  Future<void> saveTemplates(List<SessionTemplate> templates) async {
    try {
      final dataDir = await _dataDir;
      final file = File('${dataDir.path}/${AppConstants.templatesFileName}');

      final jsonData = templates.map((t) => t.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonData));
    } catch (e) {
      throw Exception('템플릿 저장 실패: $e');
    }
  }

  Future<List<SessionTemplate>> loadTemplates() async {
    try {
      final dataDir = await _dataDir;
      final file = File('${dataDir.path}/${AppConstants.templatesFileName}');

      if (!await file.exists()) return [];

      final jsonString = await file.readAsString();
      if (jsonString.isEmpty) return [];

      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => SessionTemplate.fromJson(json)).toList();
    } catch (e) {
      print('템플릿 로드 실패: $e');
      return [];
    }
  }

  Future<void> addTemplate(SessionTemplate template) async {
    final templates = await loadTemplates();
    templates.add(template);
    await saveTemplates(templates);
  }

  Future<void> updateTemplate(SessionTemplate updatedTemplate) async {
    final templates = await loadTemplates();
    final index = templates.indexWhere((t) => t.id == updatedTemplate.id);
    if (index != -1) {
      templates[index] = updatedTemplate;
      await saveTemplates(templates);
    }
  }

  Future<void> deleteTemplate(String templateId) async {
    final templates = await loadTemplates();
    templates.removeWhere((t) => t.id == templateId);
    await saveTemplates(templates);
  }

  // ========================
  // SharedPreferences 설정
  // ========================

  Future<void> saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();

    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key, value);
    }
  }

  Future<T?> getSetting<T>(String key, [T? defaultValue]) async {
    final prefs = await SharedPreferences.getInstance();

    if (T == bool) {
      return prefs.getBool(key) as T? ?? defaultValue;
    } else if (T == int) {
      return prefs.getInt(key) as T? ?? defaultValue;
    } else if (T == double) {
      return prefs.getDouble(key) as T? ?? defaultValue;
    } else if (T == String) {
      return prefs.getString(key) as T? ?? defaultValue;
    } else if (T == List<String>) {
      return prefs.getStringList(key) as T? ?? defaultValue;
    }

    return defaultValue;
  }

  // ========================
  // 백업 및 복원
  // ========================

  Future<String> createBackup() async {
    try {
      final sessions = await loadSessions();
      final templates = await loadTemplates();

      final backupData = {
        'version': AppConstants.appVersion,
        'exportedAt': DateTime.now().toIso8601String(),
        'sessions': sessions.map((s) => s.toJson()).toList(),
        'templates': templates.map((t) => t.toJson()).toList(),
      };

      final exportsDir = await _exportsDir;
      final fileName = 'backup_${DateTime.now().millisecondsSinceEpoch}.json';
      final file = File('${exportsDir.path}/$fileName');

      await file.writeAsString(jsonEncode(backupData));

      return file.path;
    } catch (e) {
      throw Exception('백업 생성 실패: $e');
    }
  }

  Future<void> restoreBackup(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('백업 파일을 찾을 수 없습니다.');
      }

      final jsonString = await file.readAsString();
      final Map<String, dynamic> backupData = jsonDecode(jsonString);

      // 세션 복원
      if (backupData['sessions'] != null) {
        final List<dynamic> sessionsJson = backupData['sessions'];
        final sessions =
            sessionsJson.map((json) => Session.fromJson(json)).toList();
        await saveSessions(sessions);
      }

      // 템플릿 복원
      if (backupData['templates'] != null) {
        final List<dynamic> templatesJson = backupData['templates'];
        final templates = templatesJson
            .map((json) => SessionTemplate.fromJson(json))
            .toList();
        await saveTemplates(templates);
      }
    } catch (e) {
      throw Exception('백업 복원 실패: $e');
    }
  }

  // ========================
  // 유틸리티
  // ========================

  Future<void> clearAllData() async {
    await saveSessions([]);
    await saveTemplates([]);

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<Map<String, int>> getStorageInfo() async {
    final sessions = await loadSessions();
    final templates = await loadTemplates();

    return {
      'sessions': sessions.length,
      'templates': templates.length,
    };
  }
}
