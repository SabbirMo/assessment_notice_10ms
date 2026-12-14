import 'package:assessment_notice_10ms/features/notices/data/datasources/notice_mock_api.dart';
import 'package:assessment_notice_10ms/features/notices/data/models/notice_model.dart';
import 'package:assessment_notice_10ms/features/notices/domain/entities/notice.dart';
import 'package:assessment_notice_10ms/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  final NoticeMockApi mockApi;

  NoticeRepositoryImpl({required this.mockApi});

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    final models = await mockApi.getNotices(unreadOnly: unreadOnly);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> markAsRead(String noticeId) {
    return mockApi.markAsRead(noticeId);
  }

  @override
  Future<void> setReadStatus(String noticeId, {required bool isRead}) {
    return mockApi.setReadStatus(noticeId, isRead: isRead);
  }

  @override
  Future<int> markAllAsRead() {
    return mockApi.markAllAsRead();
  }
}
