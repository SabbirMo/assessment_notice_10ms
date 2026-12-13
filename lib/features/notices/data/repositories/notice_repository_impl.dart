import 'package:assessment_notice_10ms/features/notices/data/datasources/notice_mock_api.dart';
import 'package:assessment_notice_10ms/features/notices/data/models/notice_model.dart';
import 'package:assessment_notice_10ms/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  final NoticeMockApi mockApi;

  NoticeRepositoryImpl({required this.mockApi});

  @override
  Future<List<NoticeModel>> getNotices({bool unreadOnly = false}) {
    return mockApi.getNotices(unreadOnly: unreadOnly);
  }

  @override
  Future<void> markAsRead(String noticeId) {
    return mockApi.markAsRead(noticeId);
  }

  @override
  Future<int> markAllAsRead() {
    return mockApi.markAllAsRead();
  }
}
