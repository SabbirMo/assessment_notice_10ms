import 'package:assessment_notice_10ms/features/notices/domain/entities/notice.dart';

abstract class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String noticeId);

  Future<void> setReadStatus(String noticeId, {required bool isRead});

  Future<int> markAllAsRead();
}
