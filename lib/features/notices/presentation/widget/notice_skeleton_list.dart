import 'package:assessment_notice_10ms/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const _chipWidths = [52.0, 92.0, 74.0, 80.0, 78.0];
  static const _titleWidths = [150.0, 175.0, 135.0, 165.0, 145.0, 160.0];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final slide = _controller.value * 3 - 1;
        final shimmerGradient = LinearGradient(
          begin: Alignment(slide - 1, -0.2),
          end: Alignment(slide + 1, 0.2),
          colors: [
            colors.shimmerBase,
            colors.shimmerHighlight,
            colors.shimmerBase,
          ],
          stops: const [0.1, 0.5, 0.9],
        );

        return ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: 24.h),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 12.h),
              child: Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  for (final width in _chipWidths)
                    Container(
                      width: width.w,
                      height: 34.h,
                      decoration: BoxDecoration(
                        gradient: shimmerGradient,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                ],
              ),
            ),
            for (var index = 0; index < widget.itemCount; index++) ...[
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 8.h),
                child: _SkeletonCard(
                  cardBg: colors.cardBg,
                  border: colors.border,
                  gradient: shimmerGradient,
                  titleWidth: _titleWidths[index % _titleWidths.length].w,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({
    required this.cardBg,
    required this.border,
    required this.gradient,
    required this.titleWidth,
  });

  final Color cardBg;
  final Color border;
  final Gradient gradient;
  final double titleWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          _shimmerBox(width: 42.w, height: 42.w, radius: 12.r),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmerBox(width: titleWidth, height: 14.h, radius: 6.r),
                SizedBox(height: 8.h),
                _shimmerBox(width: 96.w, height: 11.h, radius: 6.r),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          _shimmerBox(width: 32.w, height: 12.h, radius: 6.r),
          SizedBox(width: 8.w),
          _shimmerBox(width: 18.w, height: 18.w, radius: 9.r),
        ],
      ),
    );
  }

  Widget _shimmerBox({
    required double width,
    required double height,
    required double radius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
