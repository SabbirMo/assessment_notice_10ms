# Notice 101 — Student Notice Board (Flutter)

A clean, single-screen Flutter notice board built with **Clean Architecture**, **Riverpod (`riverpod_annotation` codegen)**, **GoRouter**, **Freezed**, **Easy Localization (EN/BN)**, and **Light/Dark Theme** support.

---

## Screenshots

| 1. Brand Splash | 2. Notices List | 3. Expanded in Place | 4. Dark Mode & Bangla |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/01_splash.png" alt="Brand Splash" width="210" /> | <img src="docs/screenshots/02_notices_list.jpg" alt="Notices List" width="210" /> | <img src="docs/screenshots/03_expanded_in_place.jpg" alt="Expanded in Place" width="210" /> | <img src="docs/screenshots/04_dark_mode_bangla.png" alt="Dark Mode & Bangla" width="210" /> |

<details>
<summary><strong>📱 View All App States (5s Skeleton, Rollback, Empty, Error, Swipe Undo & Settings)</strong></summary>
<br />

| Loading Skeleton (5s) | Save Failed (Rollback) | Unread Caught-Up |
| :---: | :---: | :---: |
| <img src="docs/screenshots/05_loading_skeleton.png" alt="Loading Skeleton" width="220" /> | <img src="docs/screenshots/10_save_failed_rollback.jpg" alt="Save Failed Rollback" width="220" /> | <img src="docs/screenshots/07_empty_state.png" alt="Unread Caught-Up" width="220" /> |

| Error + Retry | Swipe + Undo & Filter | Settings & Debug |
| :---: | :---: | :---: |
| <img src="docs/screenshots/08_error_retry.png" alt="Error Retry" width="220" /> | <img src="docs/screenshots/06_swipe_undo.png" alt="Swipe Undo" width="220" /> | <img src="docs/screenshots/09_settings_debug.png" alt="Settings & Debug Sheet" width="220" /> |

</details>

---

## Features

### Core (Must-have)
- **Single-Screen Notice Board:** Displays 12 bilingual notices (English & Bangla) loaded through a repository from a local mock API with a **5-second delay**.
- **In-Place Expand & Optimistic Read:** Tapping a notice expands it in place (no separate detail screen) and marks it as read immediately while decrementing the unread badge.
- **Mark All Read:** Optimistically marks all notices read at once.
- **Double-Tap Protection:** In-flight request guards (`_inFlightIds`, `_isMarkingAll`, and loading guard on refresh) prevent duplicate saves/refreshes from rapid taps.
- **Kind Rollback & Retry:** If a mock save fails, the item rolls back to unread and shows a floating SnackBar (`"Couldn't mark as read"`) with a **`RETRY`** action (auto-hides after 5 seconds).
- **Persistent Read State:** Read/unread states are stored in memory inside `NoticeMockApi` and persisted in `SharedPreferences` across app restarts.
- **Loading, Empty & Error States:**
  - **Loading:** 5-second sweeping shimmer skeleton list (`NoticeSkeletonList`).
  - **Empty:** Friendly empty view (`"No notices yet"` / `"You're all caught up"` under Unread filter) with pull-to-refresh.
  - **Error:** Detects offline state via `InternetAddress.lookup` (and debug switch) with `"Couldn't load notices"` and a **`Retry`** button.
- **EN / BN Localization:** Full English and Bangla support via `easy_localization` (`assets/translations/en.json` & `bn.json`) with zero hard-coded user text.
- **Light & Dark Theme:** Smooth `350ms` animated theme switching backed by a `NoticeThemeColors` `ThemeExtension` (`lerp`) and persisted in `SharedPreferences`.

### Bonus Features
- **Category Filter Chips:** `All`, `Unread` (with live count badge), `Exams`, `Classes`, and `General`.
- **Swipe to Mark Read / Unread with Undo:** Swipe any card left or right to toggle its read state with a 5-second **`UNDO`** SnackBar.
- **Attachment Chip:** Notices with an `attachment_url` show a paperclip indicator and a tappable attachment chip inside the expanded card (copies the link to clipboard).

---

## Project Structure

```text
lib/
├── core/
│   ├── localization/app_locale.dart
│   ├── router/
│   │   ├── app_page_name.dart
│   │   └── app_route.dart
│   └── theme/
│       ├── app_theme.dart          # AppColors, NoticeThemeColors (ThemeExtension), lightTheme & darkTheme
│       └── theme_provider.dart     # @riverpod persisted ThemeMode
├── features/
│   ├── splash_screen/screen/splash_screen.dart
│   └── notices/
│       ├── data/
│       │   ├── datasources/notice_mock_api.dart
│       │   ├── models/notice_model.dart        # Freezed + json_serializable + toEntity()
│       │   └── repositories/notice_repository_impl.dart
│       ├── domain/
│       │   ├── entities/notice.dart            # Freezed domain entity
│       │   └── repositories/notice_repository.dart
│       └── presentation/
│           ├── providers/provider.dart         # @riverpod codegen providers + double-tap guards
│           ├── screen/notices_screen.dart      # Never imports data layer
│           └── widget/
│               ├── notice_card.dart
│               ├── notice_debug_sheet.dart
│               ├── notice_filter_chips.dart
│               └── notice_skeleton_list.dart
└── main.dart
```

---

## How to Run

### Prerequisites
- Flutter SDK (latest stable, Dart 3)
- Android Emulator / iOS Simulator / Physical Device

### Setup & Run
```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Re-run code generation for Freezed, JSON, and Riverpod
dart run build_runner build

# 3. Verify formatting, analysis, and unit tests
dart format lib test
flutter analyze
flutter test

# 4. Run the app
flutter run
```

### How to Test All States
1. **Loading State (5s):** Launch the app or pull-to-refresh — shimmer skeleton placeholders stay visible for 5 seconds before notices appear.
2. **Empty State:**
   - Switch to the **Unread** filter after clicking **Mark all read** to see `"You're all caught up"`.
   - Or comment out the mock response lines in `lib/features/notices/data/datasources/notice_mock_api.dart` (`getNotices`) and uncomment `return [];` to see `"No notices yet"`.
3. **Error State (Offline + Retry):**
   - Turn off Wi-Fi / Mobile Data (or toggle **Fail next load** inside the top-right tune icon Settings sheet) and pull-to-refresh.
   - Reconnect internet and tap **Retry** — notices load cleanly.
4. **Save Failed Rollback + Retry:**
   - Open the top-right Settings sheet (`Icons.tune_rounded`), enable **Fail next save**, and tap an unread notice (or **Mark all read**).
   - Observe the optimistic update, automatic rollback, and floating `"Couldn't mark as read"  RETRY` SnackBar. Tap **RETRY** to complete the save.
5. **Language & Dark Mode:** Toggle **EN / বাংলা** and **Dark mode** from the Settings sheet (`Icons.tune_rounded`).

---

## Key Decisions
- **Feature-First Clean Architecture:** Separated `data`, `domain`, and `presentation` so `NoticesScreen` and widgets only depend on domain entities and Riverpod providers — never the `data` layer.
- **Riverpod Codegen (`riverpod_annotation`):** Used `@Riverpod(keepAlive: true)` for core state (`NoticeList`, `NoticeFilterState`, `AppThemeMode`) and derived `@riverpod` providers (`filteredNotices`, `unreadCount`) for reactive, minimal rebuilds.
- **Optimistic Updates + Rollback + Double-Tap Guard:** Marking a notice read/unread updates UI immediately for responsiveness, reverts cleanly if the mock API throws, and tracks in-flight IDs to ignore rapid duplicate taps.
- **`ThemeExtension` (`NoticeThemeColors`):** Centralized all Light/Dark colors with a custom `lerp` implementation so theme transitions animate smoothly across cards, borders, chips, and skeletons with zero inline hex colors in widgets.
- **No External Shimmer Package:** Built a lightweight gradient-animated shimmer skeleton directly with Flutter's `AnimationController` to keep dependencies minimal.

---

## What Was Cut
- **Dio Mock Adapter:** `dio` is included in dependencies, but per the brief (*"a plain fake class is fine too"*), a lightweight in-memory `NoticeMockApi` with `SharedPreferences` persistence was used instead of a custom Dio `HttpClientAdapter`.
- **External Browser Launch for Attachments:** Instead of adding platform-specific `url_launcher` setup, tapping an attachment chip copies the URL to the clipboard with clear SnackBar feedback.

---

## What I Would Do With More Time
- Replace `NoticeMockApi` with a Dio `HttpClientAdapter` mock interceptor and realistic pagination.
- Add full widget tests and golden tests covering all UI states (Light/Dark, EN/BN, expanded cards, swipe gestures).
- Open attachment links in an in-app browser/PDF viewer via `url_launcher` or `webview_flutter`.
- Add notice search, date-grouped section headers (`Today`, `Yesterday`, `Earlier`), and push-notification deep linking via `go_router`.

---

## AI Usage Log
All prompts used during development are logged one by one in [AI_USAGE_LOG.md](AI_USAGE_LOG.md).

---

## Demo Recording

- **30-Second Screen Recording (Google Drive):** [Watch Demo Video](https://drive.google.com/file/d/1e4-v0GRsPlunc_lg9k1-z8s_6SAzQy9b/view?usp=sharing)
