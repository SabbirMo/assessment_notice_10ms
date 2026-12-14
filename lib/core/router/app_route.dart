import 'package:assessment_notice_10ms/core/router/app_page_name.dart';
import 'package:assessment_notice_10ms/features/notices/presentation/screen/notices_screen.dart';
import 'package:assessment_notice_10ms/features/splash_screen/screen/splash_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouter = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppPageName.splash,
    routes: [
      GoRoute(
        path: AppPageName.splash,
        pageBuilder: (context, state) => CupertinoPage<void>(
          key: state.pageKey,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppPageName.noticesScreen,
        pageBuilder: (context, state) => CupertinoPage<void>(
          key: state.pageKey,
          child: const NoticesScreen(),
        ),
      ),
    ],
    errorBuilder: (context, state) =>
        Center(child: Text('page_not_found'.tr())),
  );

  return router;
});
