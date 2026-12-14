import 'package:assessment_notice_10ms/core/theme/app_theme.dart';
import 'package:assessment_notice_10ms/features/notices/domain/entities/notice.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final isRead = notice.isRead;
    final isBn = context.locale.languageCode == 'bn';
    final title = isBn ? notice.titleBn : notice.titleEn;
    final body = isBn ? notice.bodyBn : notice.bodyEn;
    final category = notice.category.toLowerCase().tr();

    return Container(
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.border),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(14.w),
                child: Row(
                  children: [
                    Container(
                      width: 42.w,
                      height: 42.w,
                      decoration: BoxDecoration(
                        color: isRead ? colors.readIconBg : colors.softTint,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        _categoryIcon(notice.category),
                        size: 20.sp,
                        color: isRead
                            ? colors.textMuted
                            : AppColors.primaryTeal,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: isExpanded ? 2 : 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: isRead
                                  ? FontWeight.w600
                                  : FontWeight.w700,
                              color: isRead
                                  ? colors.textMuted
                                  : colors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  '${_formatTime(notice.publishedAt)} · $category',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5.sp,
                                    color: isRead
                                        ? colors.textMuted
                                        : colors.textSecondary,
                                  ),
                                ),
                              ),
                              if (notice.attachmentUrl?.isNotEmpty == true) ...[
                                SizedBox(width: 6.w),
                                Icon(
                                  Icons.attach_file_rounded,
                                  size: 14.sp,
                                  color: AppColors.primaryTeal,
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (!isRead) ...[
                      SizedBox(width: 8.w),
                      Text(
                        'new_badge'.tr(),
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryTeal,
                        ),
                      ),
                    ],
                    SizedBox(width: 4.w),
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 180),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 22.sp,
                        color: isRead ? colors.textMuted : colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 180),
                crossFadeState: isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: const SizedBox.shrink(),
                secondChild: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(
                      height: 1,
                      indent: 14.w,
                      endIndent: 14.w,
                      color: colors.border,
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 16.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            body,
                            style: TextStyle(
                              fontSize: 14.sp,
                              height: 1.5,
                              color: colors.textPrimary,
                            ),
                          ),
                          if (notice.attachmentUrl?.isNotEmpty == true) ...[
                            SizedBox(height: 12.h),
                            _AttachmentChip(
                              url: notice.attachmentUrl!,
                              background: colors.softTint,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static IconData _categoryIcon(String category) => switch (category) {
    'classes' => Icons.videocam_rounded,
    'exams' => Icons.campaign_rounded,
    _ => Icons.description_rounded,
  };

  static String _formatTime(String raw) {
    final parts = raw.split(':');
    final hour = parts.length >= 2 ? int.tryParse(parts[0]) : null;
    final minute = parts.length >= 2 ? int.tryParse(parts[1]) : null;
    if (hour == null || minute == null) return raw;

    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.url, required this.background});

  final String url;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(url);
    final linkLabel = (uri?.pathSegments.isNotEmpty ?? false)
        ? uri!.pathSegments.last
        : 'view_attachment'.tr();

    return Material(
      color: background,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () {
          Clipboard.setData(ClipboardData(text: url));
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                duration: const Duration(seconds: 3),
                content: Text('${'link_copied'.tr()}: $linkLabel'),
              ),
            );
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.link_rounded,
                size: 16.sp,
                color: AppColors.primaryTeal,
              ),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(
                  linkLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryTeal,
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.open_in_new_rounded,
                size: 13.sp,
                color: AppColors.primaryTeal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
