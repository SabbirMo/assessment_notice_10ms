import 'package:assessment_notice_10ms/features/notices/data/models/notice_model.dart';

abstract class NoticeRepository {
  Future<List<NoticeModel>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String noticeId);

  Future<int> markAllAsRead();
}
