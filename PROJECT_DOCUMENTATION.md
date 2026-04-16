# 📘 QlearnE — Tài liệu Dự án

> **Tên ứng dụng:** QlearnE  
> **Tên package:** `flashcard_eng`  
> **Phiên bản:** 1.0.0+1  
> **SDK:** Flutter (Dart ^3.11.0)  
> **Nền tảng:** Android, iOS, Web, Windows, Linux, macOS

---

## 📑 Mục lục

1. [Tổng quan](#1-tổng-quan)
2. [Công nghệ sử dụng](#2-công-nghệ-sử-dụng)
3. [Kiến trúc dự án](#3-kiến-trúc-dự-án)
4. [Luồng khởi động & Authentication](#4-luồng-khởi-động--authentication)
5. [Danh sách màn hình](#5-danh-sách-màn-hình)
6. [Danh sách chức năng chi tiết](#6-danh-sách-chức-năng-chi-tiết)
7. [Cấu trúc thư mục](#7-cấu-trúc-thư-mục)
8. [Services](#8-services)
9. [Data Layer — Models & Sources](#9-data-layer--models--sources)
10. [Widget dùng chung](#10-widget-dùng-chung)
11. [Hệ thống Theme & Dark Mode](#11-hệ-thống-theme--dark-mode)
12. [Assets & Dữ liệu](#12-assets--dữ-liệu)
13. [Dependency Injection](#13-dependency-injection)
14. [App Icon](#14-app-icon)

---

## 1. Tổng quan

**QlearnE** là ứng dụng học từ vựng tiếng Anh qua flashcard và quiz, được xây dựng bằng Flutter. Ứng dụng hỗ trợ:

- Đăng nhập bằng tài khoản mock (JSON-based authentication)
- Xem và lật flashcard từ vựng với animation 3D flip
- Tìm kiếm từ vựng theo từ, nghĩa hoặc danh mục
- Nghe phát âm từ vựng qua Text-to-Speech
- Làm bài quiz trắc nghiệm với **960 câu hỏi** (5 dạng)
- Âm thanh phản hồi đúng/sai (correct.wav / wrong.wav) + haptic feedback
- Theo dõi tiến trình học tập qua thuật toán SM-2 (Spaced Repetition)
- Chuyển đổi Dark Mode / Light Mode (hỗ trợ toàn bộ màn hình)
- Quản lý hồ sơ cá nhân & đăng xuất

---

## 2. Công nghệ sử dụng

| Công nghệ | Vai trò | Phiên bản |
|---|---|---|
| **Flutter** | Framework UI đa nền tảng | SDK ^3.11.0 |
| **Dart** | Ngôn ngữ lập trình chính | ^3.11.0 |
| **Material Design 3** | Hệ thống thiết kế (`useMaterial3: true`) | — |
| **Google Fonts** | Font tùy chỉnh (`Noto Sans`) | ^6.3.0 |
| **cupertino_icons** | Bộ icon iOS | ^1.0.8 |
| **shared_preferences** | Lưu trữ key-value cục bộ (auth, theme, tiến trình) | ^2.3.2 |
| **flutter_tts** | Text-to-Speech phát âm từ vựng | ^4.2.2 |
| **audioplayers** | Phát âm thanh phản hồi (correct/wrong) | ^6.1.0 |
| **flutter_launcher_icons** | Tạo app icon cho Android/iOS | ^0.14.4 (dev) |
| **ValueNotifier** | Quản lý trạng thái reactive (auth, theme) | Built-in |
| **FutureBuilder** | Quản lý dữ liệu bất đồng bộ trên UI | Built-in |

---

## 3. Kiến trúc dự án

Dự án tổ chức theo mô hình **Feature-first** kết hợp thư mục `core/` chứa các module dùng chung:

```
┌──────────────────────────────────────────────┐
│             main.dart — Entry Point          │
│   init ThemeService, AuthService → runApp    │
├──────────────────────────────────────────────┤
│            app/ — App Config & Shell         │
│   MaterialApp, Auth gate, NavigationBar, DI  │
├──────────────────────────────────────────────┤
│              core/ — Shared Modules          │
│   Services, Data Sources, Models,            │
│   Theme, Widgets                             │
├──────────────────────────────────────────────┤
│           features/ — Feature Modules        │
│   auth, home, practice, profile              │
└──────────────────────────────────────────────┘
```

| Tầng | Vai trò | Ví dụ |
|---|---|---|
| **app/** | MaterialApp, Auth gate, Shell điều hướng, DI | `app.dart`, `app_shell.dart`, `app_dependencies.dart` |
| **core/services/** | Logic nghiệp vụ dùng chung | `auth_service.dart`, `tts_service.dart`, `srs_scheduler.dart` |
| **core/data/** | Models và Data Sources đọc từ asset JSON | `vocabulary_source.dart`, `quiz_source.dart` |
| **core/theme/** | Hệ thống màu sắc và ThemeData (light + dark) | `app_colors.dart`, `app_theme.dart` |
| **core/widgets/** | Widget tái sử dụng | `app_scaffold.dart`, `gradient_button.dart` |
| **features/** | Các module tính năng riêng biệt | `auth/`, `home/`, `practice/`, `profile/` |

---

## 4. Luồng khởi động & Authentication

```
main()
  │
  ├── WidgetsFlutterBinding.ensureInitialized()
  ├── ThemeService.load()          ← đọc dark/light từ SharedPreferences
  ├── AuthService.load()           ← đọc trạng thái đăng nhập từ SharedPreferences
  └── runApp(FlashLearnApp)
        │
        ├── ValueListenableBuilder<ThemeMode>     ← lắng nghe thay đổi theme
        │     └── ValueListenableBuilder<bool>    ← lắng nghe AuthService.isLoggedIn
        │           │
        │           ├── isLoggedIn == false → LoginPage
        │           └── isLoggedIn == true  → AppShell (3 tabs)
        │
        └── MaterialApp
              ├── theme: AppTheme.lightTheme
              ├── darkTheme: AppTheme.darkTheme
              └── themeMode: từ ThemeService
```

### Hệ thống xác thực (Mock Authentication)

- **Dữ liệu tài khoản:** Đọc từ `assets/data/mock_accounts.json`
- **Lưu trạng thái:** `SharedPreferences` (key: `auth_logged_in_v1`, `auth_user_name_v1`)
- **Login:** So khớp username + password (case-insensitive cho username)
- **Logout:** Gọi `AuthService.logout()` → set `isLoggedIn = false` → tự động chuyển về `LoginPage`
- **Reactive:** `ValueNotifier<bool>` → `ValueListenableBuilder` trong `app.dart`

---

## 5. Danh sách màn hình

### 5.1. Màn hình xác thực

| # | Màn hình | File | Mô tả |
|---|---|---|---|
| 1 | **Login** | `auth/presentation/pages/login_page.dart` | Form đăng nhập (username + password), hỗ trợ dark mode |

### 5.2. Màn hình chính (Bottom Navigation — 3 tabs)

| # | Màn hình | File | Mô tả |
|---|---|---|---|
| 2 | **Home** | `home/presentation/pages/home_page.dart` | Flashcard từ vựng — lật 3D, tìm kiếm, TTS, shuffle |
| 3 | **Practice** | `practice/presentation/pages/practice_page.dart` | Wrapper → mở QuizPage |
| 4 | **Profile** | `profile/presentation/pages/profile_page.dart` | Hồ sơ, cài đặt Dark Mode, Log Out |

### 5.3. Màn hình phụ (Push Navigation)

| # | Màn hình | File | Mô tả |
|---|---|---|---|
| 5 | **Quiz** | `practice/presentation/pages/quiz_page.dart` | Quiz 12 câu trắc nghiệm với animation, âm thanh, haptic |
| 6 | **Results** | `practice/presentation/pages/results_page.dart` | Kết quả: điểm số, accuracy, danh sách từ sai |

### 5.4. Sơ đồ điều hướng

```
                     ┌──────────────┐
                     │  main.dart   │
                     │  init async  │
                     └──────┬───────┘
                            │
                     ┌──────▼───────┐
                     │ FlashLearnApp│
                     │ Auth gate    │
                     └──────┬───────┘
                            │
                ┌───────────┴───────────┐
                │                       │
         ┌──────▼──────┐        ┌───────▼──────┐
         │  LoginPage  │        │   AppShell   │
         │  (not logged)│        │ NavigationBar│
         └─────────────┘        └───────┬──────┘
                                        │
                     ┌──────────────────┼──────────────────┐
                     │                  │                  │
                ┌────▼────┐     ┌──────▼──────┐    ┌──────▼─────┐
                │  Home   │     │  Practice   │    │  Profile   │
                │ (Cards) │     │  (→ Quiz)   │    │ (Settings) │
                └─────────┘     └──────┬──────┘    └────────────┘
                                       │
                                ┌──────▼──────┐
                                │  Quiz Page  │
                                │  (12 câu)   │
                                └──────┬──────┘
                                       │
                                ┌──────▼──────┐
                                │   Results   │
                                │    Page     │
                                └─────────────┘
```

---

## 6. Danh sách chức năng chi tiết

### 🔐 6.1. Đăng nhập (Login Page)

| Chức năng | Mô tả | Trạng thái |
|---|---|---|
| Form đăng nhập | TextField username + password (obscure) | ✅ |
| Xác thực mock | So khớp với `mock_accounts.json` | ✅ |
| Loading state | CircularProgressIndicator trong nút Sign In | ✅ |
| Error feedback | SnackBar "Invalid account" khi sai | ✅ |
| Dark mode | Gradient background + card color thay đổi theo theme | ✅ |
| Auto-redirect | Sau login thành công → AppShell (ValueNotifier) | ✅ |

### 🏠 6.2. Trang chủ — Vocabulary Cards (Home Page)

| Chức năng | Mô tả | Trạng thái |
|---|---|---|
| Banner gradient | Hiển thị số từ đang xem, nút Shuffle / Reshuffle | ✅ |
| Tìm kiếm real-time | Lọc theo từ, nghĩa, danh mục | ✅ |
| Flashcard PageView | Vuốt ngang giữa các thẻ, viewportFraction 0.92 | ✅ |
| Lật thẻ 3D | `TweenAnimationBuilder` + `Matrix4.rotateY` | ✅ |
| Mặt trước | Từ vựng, phiên âm, badge Mastered/Learning, nút TTS | ✅ |
| Mặt sau | Nghĩa, danh mục, câu ví dụ (gradient xanh đậm) | ✅ |
| Phát âm TTS | Nút volume_up → `TtsService.speakWord()` | ✅ |
| Shuffle / Reshuffle | Bật/tắt trộn thứ tự, nút refresh trộn lại | ✅ |
| Page indicator | Compact dot indicator (7 dots visible) | ✅ |
| Empty state | Thông báo khi không có kết quả tìm kiếm | ✅ |
| Error + Retry | Hiển thị lỗi + nút Retry | ✅ |
| Dark mode | Card gradient, search bar, button colors thay đổi | ✅ |

### ❓ 6.3. Quiz (Practice → Quiz Page)

| Chức năng | Mô tả | Trạng thái |
|---|---|---|
| Load 12 câu random | Từ 960 câu trong `quiz_questions.json` | ✅ |
| Timeout handling | 8s timeout + fallback force-refresh | ✅ |
| 5 dạng câu hỏi | meaning, synonym, antonym, fill_blank, definition | ✅ |
| Difficulty badge | MEDIUM (xanh lá) / HARD (đỏ) | ✅ |
| Type badge | Loại câu hỏi hiển thị trên header | ✅ |
| Chọn đáp án | Tap 1 trong 4 option (A, B, C, D) | ✅ |
| Check Answer | Hiện xanh (đúng) / đỏ (sai) với AnimatedContainer | ✅ |
| Âm thanh phản hồi | `correct.wav` / `wrong.wav` qua `AnswerSoundService` | ✅ |
| Haptic feedback | Rung nhẹ (đúng) / rung nặng (sai) | ✅ |
| AnimatedSwitcher | Slide + fade animation khi chuyển câu | ✅ |
| Skip question | Bỏ qua (tính là sai) | ✅ |
| Progress bar | Thanh progress + "N/12" | ✅ |
| Live score | Điểm tạm thời hiển thị trong quiz | ✅ |
| Navigate to Results | Sau câu cuối → Results Page | ✅ |
| Error + Retry | Lỗi / timeout → nút Retry | ✅ |
| Dark mode | Card, option tile, badge colors thay đổi | ✅ |

### 🏆 6.4. Kết quả (Results Page)

| Chức năng | Mô tả | Trạng thái |
|---|---|---|
| Trophy icon | Icon cúp lớn với shadow | ✅ |
| Điểm số | FINAL SCORE dạng `score / 100` | ✅ |
| Accuracy badge | "X% Accuracy" màu xanh lá | ✅ |
| Thông báo | "You've mastered X new words today!" | ✅ |
| Từ cần ôn | Danh sách "Words to Review" với số lỗi | ✅ |
| Review Errors | Nút gradient quay lại | ✅ |
| Back to Home | Nút quay về trang chủ | ✅ |

### 👤 6.5. Hồ sơ (Profile Page)

| Chức năng | Mô tả | Trạng thái |
|---|---|---|
| Avatar động | Chữ cái đầu từ tên đăng nhập | ✅ |
| Tên người dùng | Hiển thị từ `AuthService.userName` | ✅ |
| Daily Goal | Tile cài đặt | ⚠️ UI only |
| Notification | Tile cài đặt | ⚠️ UI only |
| Dark Mode toggle | Switch kết nối `ThemeService.toggle()` | ✅ |
| Log Out | Xóa tiến trình + gọi `AuthService.logout()` → về LoginPage | ✅ |
| Dark mode | Setting tiles, icon, text colors thay đổi | ✅ |

---

## 7. Cấu trúc thư mục

```
lib/
├── main.dart                                        # Entry point — init Theme, Auth, runApp
├── app/
│   ├── app.dart                                     # MaterialApp + Auth gate (2 ValueListenableBuilder)
│   ├── app_dependencies.dart                        # DI container
│   ├── app_icon/                                    # App icon image
│   └── app_shell.dart                               # NavigationBar shell (3 tabs, dark mode aware)
├── core/
│   ├── data/
│   │   ├── models/
│   │   │   ├── quiz_question.dart                   # QuizQuestion model
│   │   │   └── vocabulary_word.dart                 # VocabularyWord model
│   │   └── sources/
│   │       ├── quiz_source.dart                     # Load + filter + random 960 câu quiz
│   │       └── vocabulary_source.dart               # Load vocabulary từ JSON (có cache)
│   ├── services/
│   │   ├── answer_sound_service.dart                # Phát correct.wav / wrong.wav (audioplayers)
│   │   ├── auth_service.dart                        # Mock authentication (JSON + SharedPreferences)
│   │   ├── srs_scheduler.dart                       # Thuật toán SM-2 Spaced Repetition
│   │   ├── study_progress_service.dart              # Lưu tiến trình học (SharedPreferences + SRS)
│   │   ├── theme_service.dart                       # Dark/Light mode (SharedPreferences)
│   │   └── tts_service.dart                         # Text-to-Speech (flutter_tts)
│   ├── theme/
│   │   ├── app_colors.dart                          # Bảng màu (AppColors — 12 constants)
│   │   └── app_theme.dart                           # ThemeData light + dark (Noto Sans font)
│   └── widgets/
│       ├── app_gradients.dart                       # Gradient dùng chung
│       ├── app_scaffold.dart                        # Scaffold tùy chỉnh với gradient background
│       ├── app_top_bar.dart                         # Thanh tiêu đề tùy chỉnh
│       └── gradient_button.dart                     # Nút bấm gradient
└── features/
    ├── auth/
    │   └── presentation/
    │       └── pages/
    │           └── login_page.dart                  # Login form (dark mode aware)
    ├── home/
    │   └── presentation/
    │       └── pages/
    │           └── home_page.dart                   # Vocabulary flashcard (flip, search, TTS, shuffle)
    ├── practice/
    │   └── presentation/
    │       └── pages/
    │           ├── practice_page.dart               # Wrapper → QuizPage
    │           ├── quiz_page.dart                   # Quiz 12 câu (animation, sound, haptic, dark mode)
    │           └── results_page.dart                # Kết quả quiz
    └── profile/
        ├── data/repositories/
        │   └── profile_repository_impl.dart         # Profile repository implementation
        ├── domain/
        │   ├── entities/
        │   │   └── profile_overview.dart            # ProfileOverview entity
        │   ├── repositories/
        │   │   └── profile_repository.dart          # Abstract repository
        │   └── usecases/
        │       └── get_profile_overview.dart         # Use case
        └── presentation/pages/
            └── profile_page.dart                    # Profile + Settings (dark mode aware)
```

**Tổng cộng: 30 file Dart | 4 features | 6 services**

---

## 8. Services

### `AuthService`
- **File:** `core/services/auth_service.dart`
- **Vai trò:** Mock authentication — đăng nhập / đăng xuất
- **Dữ liệu:** Đọc tài khoản từ `assets/data/mock_accounts.json`
- **Lưu trữ:** `SharedPreferences` (key: `auth_logged_in_v1`, `auth_user_name_v1`)
- **API:** `load()`, `login(name, password)` → `Future<bool>`, `logout()`
- **State:** `isLoggedIn` (ValueNotifier\<bool\>), `userName` (ValueNotifier\<String\>)

### `AnswerSoundService`
- **File:** `core/services/answer_sound_service.dart`
- **Vai trò:** Phát âm thanh phản hồi khi trả lời quiz
- **Thư viện:** `audioplayers` (PlayerMode.lowLatency)
- **API:** `playCorrect()` → `sounds/correct.wav`, `playWrong()` → `sounds/wrong.wav`
- **Error handling:** Bắt lỗi silent — không block luồng trả lời

### `TtsService`
- **File:** `core/services/tts_service.dart`
- **Vai trò:** Phát âm từ vựng tiếng Anh
- **Cấu hình:** Volume 1.0, Pitch 1.0, Rate 0.45
- **Language:** Auto-detect (`en-US` → `en-GB` → `en`)
- **API:** `speakWord(String)` → `Future<bool>`, `stop()`, `lastError`

### `SrsScheduler`
- **File:** `core/services/srs_scheduler.dart`
- **Vai trò:** Thuật toán SM-2 Spaced Repetition
- **Input:** `repetitions`, `interval`, `easeFactor`, `quality` (0–5)
- **Output:** `SrsResult` (repetitions, interval, easeFactor mới)
- **Logic:**
  - Quality < 3 → reset interval = 1, repetitions = 0
  - Quality ≥ 3 → tăng repetitions, interval × easeFactor
  - EaseFactor tối thiểu = 1.3

### `StudyProgressService`
- **File:** `core/services/study_progress_service.dart`
- **Vai trò:** Lưu trữ và truy vấn tiến trình học tập
- **Lưu trữ:** `SharedPreferences` (key: `study_progress_v1`, `review_history_v1`)
- **API:**
  - `recordReview(word, quality)` → ghi nhận ôn tập + cập nhật SRS
  - `isMastered(word)` → kiểm tra thành thạo (≥ 3 repetitions)
  - `reviewedToday()` → số từ đã ôn hôm nay
  - `currentStreak()` → chuỗi ngày liên tiếp
  - `weeklyProgressLast7Days()` → 7 ngày gần nhất
  - `clearAll()` → xóa toàn bộ tiến trình

### `ThemeService`
- **File:** `core/services/theme_service.dart`
- **Vai trò:** Quản lý Dark / Light mode
- **Lưu trữ:** `SharedPreferences` (key: `theme_mode_v1`)
- **API:** `load()`, `toggle()`
- **State:** `themeMode` (ValueNotifier\<ThemeMode\>)

---

## 9. Data Layer — Models & Sources

### Models

| Model | File | Thuộc tính |
|---|---|---|
| `VocabularyWord` | `core/data/models/vocabulary_word.dart` | `word`, `phonetic`, `meaning`, `example`, `category`, `mastered` |
| `QuizQuestion` | `core/data/models/quiz_question.dart` | `id`, `type`, `question`, `options` (List), `correct` (int), `difficulty` |
| `ProfileOverview` | `profile/domain/entities/profile_overview.dart` | `name`, `level`, `dailyStreak`, `totalCards`, `cardsPerDay`, `weeklyProgress` |
| `SrsResult` | `core/services/srs_scheduler.dart` | `repetitions`, `interval`, `easeFactor` |
| `_MockAccount` | `core/services/auth_service.dart` (private) | `username`, `password`, `displayName` |

### Data Sources

| Source | File | Mô tả |
|---|---|---|
| `VocabularySource` | `core/data/sources/vocabulary_source.dart` | Load `oxford_3000_seed.json` — 36 từ vựng, có cache |
| `QuizSource` | `core/data/sources/quiz_source.dart` | Load `quiz_questions.json` — **960 câu**, filter type/difficulty, random |

### Quiz — 5 dạng câu hỏi (960 câu)

| Type | Số lượng | Ví dụ |
|---|---|---|
| `meaning` | 192 | What does "abandon" mean? |
| `synonym` | 192 | Which word is closest in meaning to "achieve"? |
| `antonym` | 192 | What is the opposite of "bold"? |
| `fill_blank` | 192 | Fill in the blank: She worked hard to ___ her dream. |
| `definition` | 192 | Which word means: "to leave permanently"? |

---

## 10. Widget dùng chung

| Widget | File | Mô tả |
|---|---|---|
| `AppScaffold` | `core/widgets/app_scaffold.dart` | Scaffold với gradient nền, SafeArea, SingleChildScrollView |
| `AppTopBar` | `core/widgets/app_top_bar.dart` | Thanh tiêu đề: leading icon, title, avatar |
| `GradientButton` | `core/widgets/gradient_button.dart` | Nút pill shape gradient xanh, shadow, hỗ trợ icon |
| `AppGradients` | `core/widgets/app_gradients.dart` | Gradient tái sử dụng: `primary`, `pale` |

---

## 11. Hệ thống Theme & Dark Mode

### Bảng màu Light (`AppColors`)

| Tên | Hex | Dùng cho |
|---|---|---|
| `background` | `#F3F7FC` | Nền app |
| `card` | `#FFFFFF` | Nền thẻ |
| `textPrimary` | `#111827` | Văn bản chính |
| `textSecondary` | `#375780` | Văn bản phụ |
| `blueDark` | `#0E4DA9` | Xanh đậm |
| `blue` | `#1D67D1` | Xanh chủ đạo (Primary) |
| `blueLight` | `#62B7F6` | Xanh nhạt |
| `mutedBlue` | `#DCE9FB` | Badge nền nhạt |
| `border` | `#D8E5F9` | Viền |
| `success` | `#13864F` | Xanh lá |
| `warning` | `#DF6A12` | Cam |
| `danger` | `#C11D2A` | Đỏ |

### Dark Mode

Toàn bộ 6 màn hình đều hỗ trợ dark mode thông qua `isDark = Theme.of(context).brightness == Brightness.dark`:

| Thành phần | Light | Dark |
|---|---|---|
| Scaffold background | `#F3F7FC` | `#000000` |
| Card/Container | `#FFFFFF` | `#121212` / `#111111` |
| Search bar fill | `#FFFFFF` | `#141414` |
| Badge background | `#DCE9FB` | `#1F2A3A` |
| Option label bg | `#E5E7EB` | `#2B2B2B` |
| Text primary | `#111827` | `#FFFFFF` |
| Text secondary | `#375780` | `Colors.white70` |
| NavigationBar bg | `#FFFFFF` | `#0B0B0B` |
| NavigationBar indicator | `#DDEAFF` | `#1F2A3A` |
| Flashcard front gradient | `#FFF → #F2F7FF` | `#101010 → #1A1A1A` |
| Flashcard back gradient | `#0B3D84 → #145CC2` | (giữ nguyên) |

### Theme Config (`AppTheme`)

- **Light:** `ThemeData.light(useMaterial3: true)` + font Noto Sans + AppColors
- **Dark:** `ThemeData.dark(useMaterial3: true)` + font Noto Sans (text trắng) + dark color scheme
- **Chuyển đổi:** `ThemeService.toggle()` ↔ `ValueListenableBuilder<ThemeMode>` trong `app.dart`
- **Persistence:** Lưu vào `SharedPreferences` key `theme_mode_v1`

---

## 12. Assets & Dữ liệu

### Data files

| File | Kích thước | Mô tả |
|---|---|---|
| `assets/data/oxford_3000_seed.json` | ~7 KB | 36 từ vựng (word, phonetic, meaning, example, category, mastered) |
| `assets/data/quiz_questions.json` | ~367 KB | **960 câu hỏi quiz** — 5 dạng × 192 từ, 4 đáp án mỗi câu |
| `assets/data/mock_accounts.json` | ~305 B | Danh sách tài khoản mock cho login |

### Sound files

| File | Kích thước | Mô tả |
|---|---|---|
| `assets/sounds/correct.wav` | ~15 KB | Âm thanh khi trả lời đúng |
| `assets/sounds/wrong.wav` | ~21 KB | Âm thanh khi trả lời sai |

### Scripts

| File | Mô tả |
|---|---|
| `scripts/generate_quiz.ps1` | PowerShell script tạo quiz_questions.json từ 192 từ vựng gốc |
| `scripts/generate_quiz.js` | Node.js script (phiên bản thay thế) |

---

## 13. Dependency Injection

### `AppDependencies`
- **File:** `app/app_dependencies.dart`
- **Vai trò:** DI container đơn giản
- **Tạo trong:** `AppShell.initState()`
- **Cung cấp:** `ProfileRepository` → `ProfilePage`

```dart
class AppDependencies {
  final ProfileRepository profileRepository;

  factory AppDependencies.create() {
    return AppDependencies(profileRepository: ProfileRepositoryImpl());
  }
}
```

---

## 14. App Icon

- **Config:** `flutter_launcher_icons` trong `pubspec.yaml`
- **Image:** `lib/app/app_icon/Gemini_Generated_Image_r0swx3r0swx3r0sw.png`
- **Android:** Adaptive icon với background trắng (`#ffffff`)
- **iOS:** Cùng icon image
- **Generate:** `flutter pub run flutter_launcher_icons`

---

## 📌 Ghi chú

1. **Tên app:** Đã đổi thành **QlearnE** (trước đó là FlashLearn)
2. **Font:** Đã chuyển sang **Noto Sans** (trước đó Plus Jakarta Sans)
3. **Authentication:** Mock-based, đọc từ JSON, lưu state bằng SharedPreferences + ValueNotifier
4. **Dark Mode:** Hỗ trợ toàn bộ 6 màn hình — sử dụng `isDark` flag nhất quán
5. **Quiz timeout:** 8 giây timeout + fallback force-refresh nếu cache rỗng
6. **Sound:** `audioplayers` với `PlayerMode.lowLatency` cho phản hồi nhanh
7. **Chức năng chưa hoàn thiện:**
   - Daily Goal → chỉ UI placeholder
   - Notification Settings → chỉ UI placeholder
   - Chưa có Onboarding / Splash Screen
   - Chưa có quản lý Deck (tạo/sửa/xóa deck)
   - ProfileOverview chưa kết nối real data từ StudyProgressService
