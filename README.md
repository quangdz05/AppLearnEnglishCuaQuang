# 📚 QlearnE — English Vocabulary Learning App

<p align="center">
  <strong>Học từ vựng tiếng Anh qua Flashcard & Quiz</strong><br/>
  <em>Built with Flutter • Material Design 3 • Dark Mode • Text-to-Speech</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.11+-02569B?logo=flutter" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.11+-0175C2?logo=dart" alt="Dart" />
  <img src="https://img.shields.io/badge/Platform-Android%20|%20iOS%20|%20Web%20|%20Desktop-green" alt="Platform" />
  <img src="https://img.shields.io/badge/License-Private-lightgrey" alt="License" />
  <img src="https://img.shields.io/badge/Version-1.0.0-blue" alt="Version" />
</p>

---

## 🎯 Giới thiệu

**QlearnE** là ứng dụng học từ vựng tiếng Anh được xây dựng bằng Flutter, kết hợp phương pháp **Flashcard** và **Quiz trắc nghiệm** để giúp người dùng ghi nhớ từ vựng hiệu quả. Ứng dụng tích hợp thuật toán **Spaced Repetition (SM-2)**, phát âm **Text-to-Speech**, và hỗ trợ **Dark Mode** toàn diện trên mọi màn hình.

### ✨ Điểm nổi bật

- 🃏 **Flashcard 3D Flip** — Lật thẻ với animation 3D mượt mà
- 🧠 **960 câu hỏi Quiz** — 5 dạng câu hỏi: meaning, synonym, antonym, fill-in-the-blank, definition
- 🔊 **Text-to-Speech** — Phát âm từ vựng tiếng Anh chuẩn
- 🔉 **Âm thanh phản hồi** — Hiệu ứng âm thanh + rung khi trả lời quiz
- 🌙 **Dark Mode** — Chuyển đổi giao diện sáng/tối trên toàn bộ 6 màn hình
- 📈 **Spaced Repetition (SM-2)** — Theo dõi tiến trình, lặp lại thông minh
- 🔍 **Tìm kiếm real-time** — Lọc từ vựng theo từ, nghĩa hoặc danh mục

---

## 📱 Screenshots

> _Chưa có screenshot — sẽ bổ sung sau._

---

## 🏗️ Kiến trúc dự án

Dự án được tổ chức theo mô hình **Feature-first Architecture** kết hợp thư mục `core/` chứa các module dùng chung:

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

| Layer | Vai trò | Ví dụ |
|---|---|---|
| `app/` | MaterialApp, Auth gate, Shell điều hướng, DI | `app.dart`, `app_shell.dart`, `app_dependencies.dart` |
| `core/services/` | Logic nghiệp vụ dùng chung | `auth_service.dart`, `tts_service.dart`, `srs_scheduler.dart` |
| `core/data/` | Models và Data Sources (JSON) | `vocabulary_source.dart`, `quiz_source.dart` |
| `core/theme/` | Hệ thống màu sắc và ThemeData | `app_colors.dart`, `app_theme.dart` |
| `core/widgets/` | Widget tái sử dụng | `app_scaffold.dart`, `gradient_button.dart` |
| `features/` | Các module tính năng chính | `auth/`, `home/`, `practice/`, `profile/` |

---

## 🛠️ Công nghệ sử dụng

| Công nghệ | Vai trò | Phiên bản |
|---|---|---|
| **Flutter** | Framework UI đa nền tảng | SDK ^3.11.0 |
| **Dart** | Ngôn ngữ lập trình chính | ^3.11.0 |
| **Material Design 3** | Hệ thống thiết kế | `useMaterial3: true` |
| **Google Fonts** | Font tùy chỉnh (Noto Sans) | ^6.3.0 |
| **shared_preferences** | Lưu trữ cục bộ (auth, theme, tiến trình) | ^2.3.2 |
| **flutter_tts** | Text-to-Speech phát âm từ vựng | ^4.2.2 |
| **audioplayers** | Phát âm thanh phản hồi quiz | ^6.1.0 |
| **flutter_launcher_icons** | Tạo app icon | ^0.14.4 (dev) |

---

## 📂 Cấu trúc thư mục

```
lib/
├── main.dart                                    # Entry point
├── app/
│   ├── app.dart                                 # MaterialApp + Auth gate
│   ├── app_dependencies.dart                    # DI container
│   ├── app_icon/                                # App icon image
│   └── app_shell.dart                           # NavigationBar shell (3 tabs)
├── core/
│   ├── data/
│   │   ├── models/
│   │   │   ├── quiz_question.dart               # QuizQuestion model
│   │   │   └── vocabulary_word.dart             # VocabularyWord model
│   │   └── sources/
│   │       ├── quiz_source.dart                 # Load 960 câu quiz từ JSON
│   │       └── vocabulary_source.dart           # Load vocabulary từ JSON
│   ├── services/
│   │   ├── answer_sound_service.dart            # Âm thanh đúng/sai
│   │   ├── auth_service.dart                    # Mock authentication
│   │   ├── srs_scheduler.dart                   # Thuật toán SM-2
│   │   ├── study_progress_service.dart          # Lưu tiến trình học
│   │   ├── theme_service.dart                   # Dark/Light mode
│   │   └── tts_service.dart                     # Text-to-Speech
│   ├── theme/
│   │   ├── app_colors.dart                      # Bảng màu ứng dụng
│   │   └── app_theme.dart                       # ThemeData light + dark
│   └── widgets/
│       ├── app_gradients.dart                   # Gradient dùng chung
│       ├── app_scaffold.dart                    # Scaffold tùy chỉnh
│       ├── app_top_bar.dart                     # App bar tùy chỉnh
│       └── gradient_button.dart                 # Nút gradient
└── features/
    ├── auth/                                    # Đăng nhập
    ├── home/                                    # Flashcard từ vựng
    ├── practice/                                # Quiz trắc nghiệm
    └── profile/                                 # Hồ sơ & cài đặt
```

**Tổng: 30 file Dart · 4 features · 6 services**

---

## 🚀 Cài đặt & Chạy

### Yêu cầu

- [Flutter SDK](https://docs.flutter.dev/get-started/install) >= 3.11.0
- Dart >= 3.11.0
- Android Studio / VS Code
- Android Emulator hoặc thiết bị thật

### Các bước

```bash
# 1. Clone dự án
git clone <repository-url>
cd FlashCardEng

# 2. Cài đặt dependencies
flutter pub get

# 3. Chạy ứng dụng
flutter run

# 4. (Tùy chọn) Tạo app icon
flutter pub run flutter_launcher_icons
```

### Tài khoản đăng nhập (Mock)

Dữ liệu tài khoản nằm trong `assets/data/mock_accounts.json`. Xem file để lấy username/password đăng nhập.

---

## 🗺️ Màn hình & Điều hướng

### Sơ đồ điều hướng

```
                     ┌──────────────┐
                     │  main.dart   │
                     │  init async  │
                     └──────┬───────┘
                            │
                     ┌──────▼───────┐
                     │ FlashLearnApp│
                     │  Auth gate   │
                     └──────┬───────┘
                            │
                ┌───────────┴───────────┐
                │                       │
         ┌──────▼──────┐       ┌────────▼─────┐
         │  LoginPage  │       │   AppShell   │
         │ (chưa login)│       │ NavigationBar│
         └─────────────┘       └───────┬──────┘
                                       │
                    ┌──────────────────┼──────────────────┐
                    │                  │                  │
               ┌────▼────┐    ┌───────▼─────┐    ┌──────▼─────┐
               │  Home   │    │  Practice   │    │  Profile   │
               │(Cards)  │    │  (→ Quiz)   │    │ (Settings) │
               └─────────┘    └──────┬──────┘    └────────────┘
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

### Danh sách màn hình

| # | Màn hình | Mô tả |
|---|---|---|
| 1 | **Login** | Form đăng nhập với mock authentication |
| 2 | **Home** | Flashcard từ vựng — lật 3D, tìm kiếm, TTS, shuffle |
| 3 | **Practice** | Chọn bài quiz để luyện tập |
| 4 | **Profile** | Hồ sơ cá nhân, Dark Mode toggle, đăng xuất |
| 5 | **Quiz** | 12 câu trắc nghiệm random với animation & âm thanh |
| 6 | **Results** | Hiển thị điểm số, accuracy, danh sách từ cần ôn lại |

---

## ⚙️ Services

| Service | Vai trò |
|---|---|
| `AuthService` | Đăng nhập/đăng xuất mock (JSON + SharedPreferences + ValueNotifier) |
| `ThemeService` | Quản lý Dark/Light mode (SharedPreferences + ValueNotifier) |
| `TtsService` | Text-to-Speech phát âm tiếng Anh (en-US/en-GB) |
| `AnswerSoundService` | Phát `correct.wav` / `wrong.wav` khi trả lời quiz |
| `SrsScheduler` | Thuật toán SM-2 Spaced Repetition |
| `StudyProgressService` | Lưu/truy vấn tiến trình học (streak, mastered, weekly) |

---

## 📊 Dữ liệu

| File | Kích thước | Nội dung |
|---|---|---|
| `oxford_3000_seed.json` | ~7 KB | 36 từ vựng Oxford (word, phonetic, meaning, example, category) |
| `quiz_questions.json` | ~367 KB | **960 câu hỏi** — 5 dạng × 192 từ, 4 đáp án mỗi câu |
| `mock_accounts.json` | ~305 B | Danh sách tài khoản đăng nhập mock |
| `correct.wav` | ~15 KB | Âm thanh trả lời đúng |
| `wrong.wav` | ~21 KB | Âm thanh trả lời sai |

### 5 dạng câu hỏi Quiz

| Dạng | Ví dụ |
|---|---|
| `meaning` | What does "abandon" mean? |
| `synonym` | Which word is closest in meaning to "achieve"? |
| `antonym` | What is the opposite of "bold"? |
| `fill_blank` | Fill in the blank: She worked hard to ___ her dream. |
| `definition` | Which word means: "to leave permanently"? |

---

## 🌙 Dark Mode

Toàn bộ **6 màn hình** đều hỗ trợ Dark Mode với hệ thống màu sắc nhất quán:

| Thành phần | Light | Dark |
|---|---|---|
| Background | `#F3F7FC` | `#000000` |
| Card | `#FFFFFF` | `#121212` |
| Text primary | `#111827` | `#FFFFFF` |
| Text secondary | `#375780` | `white70` |
| NavigationBar | `#FFFFFF` | `#0B0B0B` |

Chuyển đổi qua **Profile → Dark Mode toggle**, lưu trạng thái vào `SharedPreferences`.

---

## 📌 Ghi chú phát triển

### Đã hoàn thành ✅
- Hệ thống đăng nhập mock (JSON-based)
- Flashcard từ vựng với 3D flip animation
- 960 câu quiz trắc nghiệm (5 dạng)
- Text-to-Speech phát âm
- Âm thanh phản hồi + haptic feedback
- Dark Mode toàn diện
- Thuật toán SM-2 Spaced Repetition
- Tìm kiếm real-time + shuffle

### Chưa hoàn thành ⚠️
- Daily Goal → chỉ UI placeholder
- Notification Settings → chỉ UI placeholder
- Onboarding / Splash Screen
- Quản lý Deck (tạo/sửa/xóa)
- ProfileOverview chưa kết nối real data từ StudyProgressService

---

## 📄 Tài liệu bổ sung

- [PROJECT_DOCUMENTATION.md](./PROJECT_DOCUMENTATION.md) — Tài liệu chi tiết toàn bộ dự án (kiến trúc, services, theme, data layer, widgets)

---

<p align="center">
  <strong>QlearnE</strong> — Học từ vựng mỗi ngày, tiến bộ mỗi ngày 🚀
</p>
