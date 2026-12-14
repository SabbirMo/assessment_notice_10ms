import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasources/notice_mock_api.dart';
import '../../data/repositories/notice_repository_impl.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

part 'provider.g.dart';

enum NoticeFilter { all, unread, exams, classes, general }

@Riverpod(keepAlive: true)
NoticeMockApi noticeMockApi(Ref ref) => NoticeMockApi();

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(mockApi: ref.watch(noticeMockApiProvider));
}

@Riverpod(keepAlive: true)
class NoticeFilterState extends _$NoticeFilterState {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void setFilter(NoticeFilter filter) => state = filter;
}

@Riverpod(keepAlive: true)
class NoticeList extends _$NoticeList {
  final Set<String> _inFlightIds = {};
  bool _isMarkingAll = false;

  @override
  Future<List<Notice>> build() => _fetchNotices();

  Future<List<Notice>> _fetchNotices() =>
      ref.read(noticeRepositoryProvider).getNotices();

  Future<void> refreshNotices() async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchNotices);
  }

  Future<void> markAsRead(String noticeId) =>
      setReadStatus(noticeId, isRead: true);

  Future<void> setReadStatus(String noticeId, {required bool isRead}) async {
    if (_isMarkingAll || _inFlightIds.contains(noticeId)) return;

    final previous = state.value;
    if (previous == null) return;

    final current = previous.where((n) => n.id == noticeId).firstOrNull;
    if (current == null || current.isRead == isRead) return;

    _inFlightIds.add(noticeId);
    state = AsyncData([
      for (final n in previous)
        if (n.id == noticeId) n.copyWith(isRead: isRead) else n,
    ]);

    try {
      await ref
          .read(noticeRepositoryProvider)
          .setReadStatus(noticeId, isRead: isRead);
    } catch (_) {
      state = AsyncData(previous);
      rethrow;
    } finally {
      _inFlightIds.remove(noticeId);
    }
  }

  Future<void> markAllAsRead() async {
    if (_isMarkingAll) return;

    final previous = state.value;
    if (previous == null || !previous.any((n) => !n.isRead)) return;

    _isMarkingAll = true;
    state = AsyncData([for (final n in previous) n.copyWith(isRead: true)]);

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
    } catch (_) {
      state = AsyncData(previous);
      rethrow;
    } finally {
      _isMarkingAll = false;
    }
  }
}

@riverpod
AsyncValue<List<Notice>> filteredNotices(Ref ref) {
  final noticesAsync = ref.watch(noticeListProvider);
  final filter = ref.watch(noticeFilterStateProvider);

  return noticesAsync.whenData((notices) {
    return switch (filter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == 'exams').toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == 'classes').toList(),
      NoticeFilter.general =>
        notices.where((n) => n.category == 'general').toList(),
    };
  });
}

@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticeListProvider).value ?? [];
  return notices.where((n) => !n.isRead).length;
}
