import 'package:assessment_notice_10ms/features/notices/domain/entities/notice.dart';
import 'package:assessment_notice_10ms/features/notices/domain/repositories/notice_repository.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/providers/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository(this._items);

  List<Notice> _items;
  bool shouldFailSave = false;
  int setReadCalls = 0;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    return unreadOnly ? _items.where((n) => !n.isRead).toList() : _items;
  }

  @override
  Future<void> markAsRead(String noticeId) =>
      setReadStatus(noticeId, isRead: true);

  @override
  Future<void> setReadStatus(String noticeId, {required bool isRead}) async {
    setReadCalls++;
    await Future<void>.delayed(const Duration(milliseconds: 20));
    if (shouldFailSave) {
      shouldFailSave = false;
      throw Exception('Mock save failed');
    }
    _items = [
      for (final n in _items)
        if (n.id == noticeId) n.copyWith(isRead: isRead) else n,
    ];
  }

  @override
  Future<int> markAllAsRead() async {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    if (shouldFailSave) {
      shouldFailSave = false;
      throw Exception('Mock save failed');
    }
    final count = _items.where((n) => !n.isRead).length;
    _items = [for (final n in _items) n.copyWith(isRead: true)];
    return count;
  }
}

List<Notice> _sampleNotices() => const [
  Notice(
    id: 'n_1',
    category: 'classes',
    titleEn: 'Class rescheduled',
    titleBn: 'ক্লাসের সময় পরিবর্তন',
    bodyEn: 'Math class moved to 5 PM.',
    bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
    publishedAt: '09:45:00',
    isRead: false,
  ),
  Notice(
    id: 'n_2',
    category: 'exams',
    titleEn: 'Exam reminder',
    titleBn: 'পরীক্ষার অনুস্মারক',
    bodyEn: 'Model Test 2 tomorrow.',
    bodyBn: 'মডেল টেস্ট ২ আগামীকাল।',
    publishedAt: '16:00:00',
    isRead: false,
    attachmentUrl: 'https://10minuteschool.com/exam-routine.pdf',
  ),
  Notice(
    id: 'n_3',
    category: 'general',
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Monday is a holiday.',
    bodyBn: 'সোমবার ছুটি।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
];

void main() {
  test(
    'loads notices, computes unread count, and filters by category',
    () async {
      final repo = _FakeNoticeRepository(_sampleNotices());
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final loaded = await container.read(noticeListProvider.future);
      expect(loaded.length, 3);
      expect(container.read(unreadCountProvider), 2);

      container
          .read(noticeFilterStateProvider.notifier)
          .setFilter(NoticeFilter.unread);
      expect(container.read(filteredNoticesProvider).value?.length, 2);

      container
          .read(noticeFilterStateProvider.notifier)
          .setFilter(NoticeFilter.exams);
      expect(container.read(filteredNoticesProvider).value?.single.id, 'n_2');
    },
  );

  test(
    'optimistic markAsRead rolls back on failure and prevents double taps',
    () async {
      final repo = _FakeNoticeRepository(_sampleNotices());
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticeListProvider.future);
      final notifier = container.read(noticeListProvider.notifier);

      // Double-tap protection: firing twice concurrently only invokes repository once
      await Future.wait([
        notifier.markAsRead('n_1'),
        notifier.markAsRead('n_1'),
      ]);
      expect(repo.setReadCalls, 1);
      expect(container.read(unreadCountProvider), 1);

      // Rollback on save failure
      repo.shouldFailSave = true;
      await expectLater(notifier.markAsRead('n_2'), throwsException);
      expect(container.read(unreadCountProvider), 1);
      expect(
        container
            .read(noticeListProvider)
            .value
            ?.firstWhere((n) => n.id == 'n_2')
            .isRead,
        isFalse,
      );
    },
  );

  test('markAllAsRead marks all read and rolls back if save fails', () async {
    final repo = _FakeNoticeRepository(_sampleNotices());
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    await container.read(noticeListProvider.future);
    final notifier = container.read(noticeListProvider.notifier);

    repo.shouldFailSave = true;
    await expectLater(notifier.markAllAsRead(), throwsException);
    expect(container.read(unreadCountProvider), 2);

    await notifier.markAllAsRead();
    expect(container.read(unreadCountProvider), 0);
  });
}
