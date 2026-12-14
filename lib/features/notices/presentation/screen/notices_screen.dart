import 'package:assessment_notice_10ms/core/theme/app_theme.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/providers/provider.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/widget/notice_card.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/widget/notice_debug_sheet.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/widget/notice_filter_chips.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/widget/notice_skeleton_list.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  String? _expandedId;

  void _showSaveError({required VoidCallback onRetry}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 5),
          persist: false,
          content: Text('save_error'.tr()),
          action: SnackBarAction(
            label: 'retry_action'.tr(),
            onPressed: onRetry,
          ),
        ),
      );
  }

  void _openSettings() {
    showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => const NoticeDebugSheet(),
    );
  }

  Future<void> _onMarkAllRead() async {
    try {
      await ref.read(noticeListProvider.notifier).markAllAsRead();
    } catch (_) {
      _showSaveError(onRetry: _onMarkAllRead);
    }
  }

  Future<void> _setNoticeReadStatus(
    String id, {
    required bool isRead,
    bool showUndo = false,
  }) async {
    try {
      await ref
          .read(noticeListProvider.notifier)
          .setReadStatus(id, isRead: isRead);
      if (showUndo && mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              duration: const Duration(seconds: 3),
              persist: false,
              content: Text(isRead ? 'marked_read'.tr() : 'marked_unread'.tr()),
              action: SnackBarAction(
                label: 'undo'.tr(),
                onPressed: () => _setNoticeReadStatus(id, isRead: !isRead),
              ),
            ),
          );
      }
    } catch (_) {
      _showSaveError(onRetry: () => _setNoticeReadStatus(id, isRead: isRead));
    }
  }

  Future<void> _onCardTap(String id, bool isRead) async {
    setState(() => _expandedId = _expandedId == id ? null : id);
    if (!isRead) {
      await _setNoticeReadStatus(id, isRead: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final noticesAsync = ref.watch(filteredNoticesProvider);
    final unreadCount = ref.watch(unreadCountProvider);
    final currentFilter = ref.watch(noticeFilterStateProvider);
    final showDataControls = !noticesAsync.isLoading && !noticesAsync.hasError;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16.w,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'notices'.tr(),
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w700),
            ),
            if (showDataControls && unreadCount > 0) ...[
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: colors.softTint,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  '$unreadCount',
                  style: TextStyle(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryTeal,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (showDataControls)
            TextButton(
              onPressed: unreadCount > 0 ? _onMarkAllRead : null,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryTeal,
              ),
              child: Text(
                'mark_all_read'.tr(),
                style: TextStyle(
                  fontSize: 13.5.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          IconButton(
            onPressed: _openSettings,
            icon: Icon(Icons.tune_rounded, size: 21.sp),
          ),
          SizedBox(width: 4.w),
        ],
      ),
      body: Column(
        children: [
          if (showDataControls)
            NoticeFilterChips(
              onFilterChanged: () => setState(() => _expandedId = null),
            ),
          Expanded(
            child: noticesAsync.when(
              skipLoadingOnRefresh: false,
              loading: () => const NoticeSkeletonList(),
              error: (_, _) => Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 72.w,
                        height: 72.w,
                        decoration: BoxDecoration(
                          color: colors.errorSoftBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.warning_amber_rounded,
                          size: 34.sp,
                          color: colors.errorIcon,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'load_error'.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        'error_subtitle'.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.5.sp,
                          height: 1.4,
                          color: colors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 18.h),
                      ElevatedButton(
                        onPressed: () => ref
                            .read(noticeListProvider.notifier)
                            .refreshNotices(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryTeal,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const StadiumBorder(),
                          padding: EdgeInsets.symmetric(
                            horizontal: 28.w,
                            vertical: 10.h,
                          ),
                        ),
                        child: Text(
                          'retry'.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              data: (notices) {
                if (notices.isEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primaryTeal,
                    onRefresh: () =>
                        ref.read(noticeListProvider.notifier).refreshNotices(),
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 32.w),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 72.w,
                                    height: 72.w,
                                    decoration: BoxDecoration(
                                      color: colors.softTint,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.campaign_rounded,
                                      size: 34.sp,
                                      color: AppColors.primaryTeal,
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    currentFilter == NoticeFilter.unread
                                        ? 'empty_unread'.tr()
                                        : 'empty_all'.tr(),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    'empty_subtitle'.tr(),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13.5.sp,
                                      height: 1.4,
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColors.primaryTeal,
                  onRefresh: () =>
                      ref.read(noticeListProvider.notifier).refreshNotices(),
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                    itemCount: notices.length,
                    separatorBuilder: (_, _) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      final notice = notices[index];
                      return Dismissible(
                        key: ValueKey(notice.id),
                        background: _SwipeBackground(
                          isRead: notice.isRead,
                          alignment: Alignment.centerLeft,
                        ),
                        secondaryBackground: _SwipeBackground(
                          isRead: notice.isRead,
                          alignment: Alignment.centerRight,
                        ),
                        confirmDismiss: (_) async {
                          await _setNoticeReadStatus(
                            notice.id,
                            isRead: !notice.isRead,
                            showUndo: true,
                          );
                          return false;
                        },
                        child: NoticeCard(
                          notice: notice,
                          isExpanded: _expandedId == notice.id,
                          onTap: () => _onCardTap(notice.id, notice.isRead),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.isRead, required this.alignment});

  final bool isRead;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final isLeft = alignment == Alignment.centerLeft;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: isRead ? AppColors.darkNavy : AppColors.primaryTeal,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLeft) ...[
            Icon(
              isRead
                  ? Icons.mark_email_unread_outlined
                  : Icons.mark_email_read_outlined,
              color: Colors.white,
              size: 20.sp,
            ),
            SizedBox(width: 8.w),
          ],
          Text(
            isRead ? 'mark_unread'.tr() : 'mark_read'.tr(),
            style: TextStyle(
              color: Colors.white,
              fontSize: 13.5.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (!isLeft) ...[
            SizedBox(width: 8.w),
            Icon(
              isRead
                  ? Icons.mark_email_unread_outlined
                  : Icons.mark_email_read_outlined,
              color: Colors.white,
              size: 20.sp,
            ),
          ],
        ],
      ),
    );
  }
}
