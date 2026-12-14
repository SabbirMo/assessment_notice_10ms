import 'dart:convert';
import 'dart:io';

import 'package:assessment_notice_10ms/features/notices/data/models/notice_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NoticeMockApi {
  List<NoticeModel> notices = [];

  bool isInitialized = false;

  bool debugFailNextLoad = false;
  bool debugFailNextSave = false;

  Future<bool> _hasInternet() async {
    if (kIsWeb) return true;
    try {
      final result = await InternetAddress.lookup(
        'google.com',
      ).timeout(const Duration(seconds: 3));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> initialize() async {
    if (isInitialized) return;

    final response = await rootBundle.loadString('assets/data/notices.json');

    final Map<String, dynamic> data = jsonDecode(response);

    final List<dynamic> noticesList = data['notices'];

    //save the read status from shared preferences
    final prefs = await SharedPreferences.getInstance();
    final savedReadStates = prefs.getString('read_status');

    final Map<String, dynamic> readStates = savedReadStates != null
        ? jsonDecode(savedReadStates) as Map<String, dynamic>
        : {};

    notices = noticesList.map((item) {
      final notice = NoticeModel.fromJson(item as Map<String, dynamic>);

      return notice.copyWith(
        isRead: readStates.containsKey(notice.id)
            ? readStates[notice.id] as bool
            : notice.isRead,
      );
    }).toList();
    isInitialized = true;
  }

  // GET /notices and GET /notices?filter=unread
  Future<List<NoticeModel>> getNotices({bool unreadOnly = false}) async {
    await Future.delayed(const Duration(seconds: 5));

    if (debugFailNextLoad) {
      debugFailNextLoad = false;
      throw Exception('Failed to load notices');
    }

    if (!await _hasInternet()) {
      throw Exception('No internet connection');
    }

    // Comment out the lines below and uncomment `return [];` to test Empty State
    await initialize();
    if (unreadOnly) {
      return notices.where((notice) => !notice.isRead).toList();
    }
    return List.unmodifiable(notices);
    // return [];
  }

  // POST /notices/:id/read
  Future<void> markAsRead(String noticeId) =>
      setReadStatus(noticeId, isRead: true);

  // Toggle read / unread status with persistence
  Future<void> setReadStatus(String noticeId, {required bool isRead}) async {
    await initialize();

    await Future.delayed(const Duration(milliseconds: 300));

    if (debugFailNextSave) {
      debugFailNextSave = false;
      throw Exception('Failed to update notice status');
    }

    final noticeIndex = notices.indexWhere((notice) => notice.id == noticeId);

    if (noticeIndex != -1) {
      notices[noticeIndex] = notices[noticeIndex].copyWith(isRead: isRead);
      await _saveReadStates();
    } else {
      throw Exception('Notice not found');
    }
  }

  // POST /notices/read-all
  Future<int> markAllAsRead() async {
    await initialize();

    await Future.delayed(const Duration(milliseconds: 300));

    if (debugFailNextSave) {
      debugFailNextSave = false;
      throw Exception('Mock save failed');
    }

    int updatedCount = 0;

    notices = notices.map((notice) {
      if (!notice.isRead) {
        updatedCount++;

        return notice.copyWith(isRead: true);
      }

      return notice;
    }).toList();

    await _saveReadStates();

    return updatedCount;
  }

  Future<void> _saveReadStates() async {
    final prefs = await SharedPreferences.getInstance();

    final readStates = {for (final notice in notices) notice.id: notice.isRead};

    await prefs.setString('read_status', jsonEncode(readStates));
  }
}
