# AI Usage Log — Notice 101

This file documents the step-by-step AI prompts used to design, build, refine, and verify the **Notice 101** Flutter project.

---

## 1. Project Setup, Routing & Splash Screen
> Set up a Flutter project using Clean Architecture feature folders (`features/notices/{data,domain,presentation}` and `features/splash_screen`), `go_router` with named route constants (`AppPageName`, `AppRoute`), `flutter_riverpod`, `flutter_screenutil`, and an animated splash screen that navigates to `NoticesScreen`.

- **Files:** `lib/main.dart`, `lib/core/router/app_page_name.dart`, `lib/core/router/app_route.dart`, `lib/features/splash_screen/screen/splash_screen.dart`

---

## 2. Notice Data Model, Domain Entity & Freezed Codegen
> Create a Freezed + `json_serializable` `NoticeModel` matching `assets/data/notices.json` (`id`, `category`, `title_en`, `title_bn`, `body_en`, `body_bn`, `published_at`, `is_read`) and a separate pure domain entity `Notice` with a `toEntity()` mapper. Run `build_runner` and resolve all analyzer errors.

- **Files:** `assets/data/notices.json`, `lib/features/notices/data/models/notice_model.dart`, `lib/features/notices/domain/entities/notice.dart`

---

## 3. Mock API with Persistence & Clean Architecture Repository
> Build a `NoticeMockApi` reading 12 bilingual notices from `assets/data/notices.json`, keeping read flags in memory and persisting them in `SharedPreferences` across app restarts, with `debugFailNextLoad` and `debugFailNextSave` switches. Wire `NoticeRepository` (domain) and `NoticeRepositoryImpl` (data) so presentation only consumes domain `Notice` entities.

- **Files:** `lib/features/notices/data/datasources/notice_mock_api.dart`, `lib/features/notices/domain/repositories/notice_repository.dart`, `lib/features/notices/data/repositories/notice_repository_impl.dart`

---

## 4. Riverpod Codegen Providers, Optimistic Updates & Double-Tap Protection
> Implement Riverpod providers using `riverpod_annotation` and `riverpod_generator` codegen (`noticeMockApiProvider`, `noticeRepositoryProvider`, `noticeFilterStateProvider`, `noticeListProvider`, `filteredNoticesProvider`, `unreadCountProvider`). Add optimistic `markAsRead`, `setReadStatus`, and `markAllAsRead` with rollback on failure and in-flight guards (`_inFlightIds`, `_isMarkingAll`) to protect against double taps.

- **Files:** `lib/features/notices/presentation/providers/provider.dart`, `lib/features/notices/presentation/providers/provider.g.dart`

---

## 5. Notices Screen UI & Wireframe Notice Card
> Build `NoticesScreen` matching the wireframe: bold `Notices` header with unread badge, `Mark all read`, preferences/debug trigger, wrapping pill filter chips (`All`, `Unread` with count badge, `Exams`, `Classes`, `General`), and expandable `NoticeCard` items that show category icons, 12-hour formatted time, a `New` indicator for unread items, muted read styling, and smooth in-place expansion without a separate detail screen.

- **Files:** `lib/features/notices/presentation/screen/notices_screen.dart`, `lib/features/notices/presentation/widget/notice_card.dart`, `lib/features/notices/presentation/widget/notice_filter_chips.dart`

---

## 6. Light & Dark Theme with Smooth Transitions
> Apply the suggested palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) in `AppColors` and `AppTheme` (`lightTheme` and `darkTheme`). Add a `NoticeThemeColors` `ThemeExtension` with `lerp` so no inline hex colors remain in widgets, persist `ThemeMode` with `SharedPreferences` using `@riverpod` (`AppThemeMode`), and configure `350ms` `Curves.easeInOutCubic` theme animation for smooth Light ↔ Dark transitions.

- **Files:** `lib/core/theme/app_theme.dart`, `lib/core/theme/theme_provider.dart`, `lib/core/theme/theme_provider.g.dart`

---

## 7. Easy Localization (English & Bangla)
> Configure `easy_localization` with `assets/translations/en.json` and `assets/translations/bn.json` so all UI labels, filter chips, empty/error states, snackbars, settings, and notice titles/bodies switch cleanly between English and Bangla with no hard-coded user text.

- **Files:** `lib/core/localization/app_locale.dart`, `assets/translations/en.json`, `assets/translations/bn.json`, `lib/main.dart`

---

## 8. Loading, Empty, Error & Save Rollback States
> Implement all required screen states:
> 1. **Loading State:** 5-second delay in `NoticeMockApi.getNotices()` with a theme-aware sweeping shimmer `NoticeSkeletonList`.
> 2. **Empty State:** Megaphone empty view (`"No notices yet"` / `"You're all caught up"`) with pull-to-refresh and a clear mock-response toggle comment for verification.
> 3. **Error State:** Real internet connectivity check (`InternetAddress.lookup`) plus `debugFailNextLoad` switch, showing `"Couldn't load notices"` with a `Retry` pill button.
> 4. **Save Failed Rollback:** Floating dark SnackBar (`"Couldn't mark as read"`) with an amber `RETRY` action that auto-dismisses after 5 seconds (`persist: false`).

- **Files:** `lib/features/notices/presentation/widget/notice_skeleton_list.dart`, `lib/features/notices/presentation/widget/notice_debug_sheet.dart`, `lib/features/notices/presentation/screen/notices_screen.dart`, `lib/features/notices/data/datasources/notice_mock_api.dart`

---

## 9. Bonus Features (Swipe with Undo & Attachment Chip)
> Add the optional bonus features:
> - Category filter chips (`Exams`, `Classes`, `General`).
> - Swipe left or right on any `NoticeCard` (`Dismissible` with `confirmDismiss`) to toggle read/unread state with a 5-second `UNDO` SnackBar (`persist: false`).
> - Optional `attachment_url` (`attachmentUrl`) field in `NoticeModel` / `Notice` and a tappable attachment chip inside expanded cards that copies the link to clipboard.

- **Files:** `assets/data/notices.json`, `lib/features/notices/data/models/notice_model.dart`, `lib/features/notices/domain/entities/notice.dart`, `lib/features/notices/presentation/widget/notice_card.dart`, `lib/features/notices/presentation/screen/notices_screen.dart`

---

## 10. Brief Audit, Unit Tests & Documentation
> Audit the entire codebase against the Notice 101 specification PDF, fix remaining gaps (exact `#0891B2` hex color, double-tap protection, `riverpod_annotation` codegen, theme extension colors, localized router error text), add Riverpod unit tests for loading, filtering, optimistic updates, rollback, and double-tap protection, and verify with `dart format`, `flutter analyze`, and `flutter test`.

- **Files:** `test/widget_test.dart`, `README.md`, `AI_USAGE_LOG.md`
