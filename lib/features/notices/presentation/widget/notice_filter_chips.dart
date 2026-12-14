import 'package:assessment_notice_10ms/core/theme/app_theme.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/providers/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeFilterChips extends ConsumerWidget {
  const NoticeFilterChips({super.key, required this.onFilterChanged});

  final VoidCallback onFilterChanged;

  static const _filters = [
    (NoticeFilter.all, 'all'),
    (NoticeFilter.unread, 'unread'),
    (NoticeFilter.exams, 'exams'),
    (NoticeFilter.classes, 'classes'),
    (NoticeFilter.general, 'general'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.noticeColors;
    final activeFilter = ref.watch(noticeFilterStateProvider);
    final unreadCount = ref.watch(unreadCountProvider);

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 12.h),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            for (final (filter, key) in _filters)
              _buildChip(
                colors: colors,
                label: key.tr(),
                isSelected: activeFilter == filter,
                badgeCount: filter == NoticeFilter.unread && unreadCount > 0
                    ? unreadCount
                    : null,
                onTap: () {
                  ref
                      .read(noticeFilterStateProvider.notifier)
                      .setFilter(filter);
                  onFilterChanged();
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip({
    required NoticeThemeColors colors,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    int? badgeCount,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: ShapeDecoration(
        color: isSelected ? AppColors.primaryTeal : colors.cardBg,
        shape: StadiumBorder(
          side: BorderSide(
            color: isSelected ? AppColors.primaryTeal : colors.border,
          ),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.5.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? Colors.white : colors.textPrimary,
                  ),
                ),
                if (badgeCount != null) ...[
                  SizedBox(width: 6.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 0.22)
                          : colors.softTint,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: TextStyle(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? Colors.white
                            : AppColors.primaryTeal,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
