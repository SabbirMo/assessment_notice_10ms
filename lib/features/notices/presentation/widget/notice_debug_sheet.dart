import 'package:assessment_notice_10ms/core/localization/app_locale.dart';
import 'package:assessment_notice_10ms/core/theme/app_theme.dart';
import 'package:assessment_notice_10ms/core/theme/theme_provider.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/providers/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeDebugSheet extends ConsumerStatefulWidget {
  const NoticeDebugSheet({super.key});

  @override
  ConsumerState<NoticeDebugSheet> createState() => _NoticeDebugSheetState();
}

class _NoticeDebugSheetState extends ConsumerState<NoticeDebugSheet> {
  @override
  Widget build(BuildContext context) {
    final mockApi = ref.read(noticeMockApiProvider);
    final isDarkMode = ref.watch(appThemeModeProvider) == ThemeMode.dark;
    final isBn = context.locale.languageCode == 'bn';

    final colors = context.noticeColors;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: colors.border,
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'settings'.tr(),
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: 14.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'language'.tr(),
                  style: TextStyle(
                    fontSize: 14.5.sp,
                    fontWeight: FontWeight.w500,
                    color: colors.textPrimary,
                  ),
                ),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('EN')),
                    ButtonSegment(value: true, label: Text('বাংলা')),
                  ],
                  selected: {isBn},
                  showSelectedIcon: false,
                  onSelectionChanged: (selected) {
                    context.setLocale(
                      selected.first ? AppLocale.bn : AppLocale.en,
                    );
                  },
                ),
              ],
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primaryTeal,
              title: Text(
                'dark_mode'.tr(),
                style: TextStyle(fontSize: 14.5.sp, color: colors.textPrimary),
              ),
              value: isDarkMode,
              onChanged: (value) =>
                  ref.read(appThemeModeProvider.notifier).setDark(value),
            ),
            Divider(color: colors.border),
            SizedBox(height: 8.h),
            Text(
              'debug_options'.tr(),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: colors.textSecondary,
              ),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primaryTeal,
              title: Text(
                'fail_next_load'.tr(),
                style: TextStyle(fontSize: 14.sp, color: colors.textPrimary),
              ),
              value: mockApi.debugFailNextLoad,
              onChanged: (value) =>
                  setState(() => mockApi.debugFailNextLoad = value),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primaryTeal,
              title: Text(
                'fail_next_save'.tr(),
                style: TextStyle(fontSize: 14.sp, color: colors.textPrimary),
              ),
              value: mockApi.debugFailNextSave,
              onChanged: (value) =>
                  setState(() => mockApi.debugFailNextSave = value),
            ),
          ],
        ),
      ),
    );
  }
}
