# 🗺️ QlearnE — Roadmap Phát triển

> **Cập nhật lần cuối:** 16/04/2026  
> **Phiên bản hiện tại:** 1.0.0

---

## 📊 Trạng thái tổng quan

| Hạng mục | Hoàn thành | Ghi chú |
|---|---|---|
| Core Features | ✅ 90% | Flashcard, Quiz, TTS, Dark Mode |
| Authentication | ✅ 100% | Mock-based (JSON) |
| UI/UX | ✅ 85% | 6 màn hình, dark mode toàn diện |
| Data Layer | ✅ 80% | 36 từ, 960 câu quiz |
| Study Tracking | ⚠️ 60% | SM-2 có, nhưng chưa kết nối UI |
| Settings | ⚠️ 30% | Dark Mode OK, Daily Goal / Notification chỉ placeholder |

---

## ✅ Đã hoàn thành (v1.0.0)

### 🔐 Authentication
- [x] Đăng nhập mock qua JSON (`mock_accounts.json`)
- [x] Lưu trạng thái login bằng `SharedPreferences`
- [x] Reactive auth gate (`ValueNotifier` + `ValueListenableBuilder`)
- [x] Đăng xuất + xóa tiến trình

### 🏠 Home — Vocabulary Flashcard
- [x] Flashcard 3D flip với `TweenAnimationBuilder` + `Matrix4.rotateY`
- [x] Mặt trước: từ vựng, phiên âm, badge Mastered/Learning, nút TTS
- [x] Mặt sau: nghĩa, danh mục, câu ví dụ
- [x] Tìm kiếm real-time (từ, nghĩa, danh mục)
- [x] Shuffle / Reshuffle thứ tự thẻ
- [x] Page indicator compact (7 dots)
- [x] Text-to-Speech phát âm (en-US / en-GB)
- [x] Empty state + Error + Retry

### ❓ Practice — Quiz
- [x] 960 câu hỏi trắc nghiệm (5 dạng)
- [x] Random 12 câu mỗi lần chơi
- [x] Animation chuyển câu (`AnimatedSwitcher`)
- [x] Âm thanh phản hồi đúng/sai (`audioplayers`)
- [x] Haptic feedback (rung nhẹ/nặng)
- [x] Difficulty + Type badge
- [x] Skip question (tính sai)
- [x] Progress bar + Live score
- [x] 8s timeout handling + fallback

### 🏆 Results
- [x] Hiển thị điểm, accuracy, danh sách từ sai
- [x] Nút Review Errors + Back to Home

### 👤 Profile
- [x] Avatar động (chữ cái đầu)
- [x] Tên người dùng từ AuthService
- [x] Dark Mode toggle kết nối `ThemeService`
- [x] Log Out + xóa tiến trình

### 🌙 Dark Mode
- [x] Hỗ trợ toàn bộ 6 màn hình
- [x] Lưu trạng thái vào `SharedPreferences`
- [x] Reactive chuyển đổi không cần restart

### 🎨 Design System
- [x] `AppColors` — 12 hằng số màu
- [x] `AppTheme` — Light + Dark ThemeData
- [x] Font Noto Sans (Google Fonts)
- [x] Reusable widgets: `AppScaffold`, `GradientButton`, `AppTopBar`

---

## 🔜 Phase 2 — Cải thiện trải nghiệm (v1.1.0)

### 📱 Onboarding & Polish
- [ ] Splash Screen với logo + animation
- [ ] Onboarding 3 slides (giới thiệu tính năng)
- [ ] Loading skeleton thay vì CircularProgressIndicator

### 📊 Kết nối dữ liệu thực
- [ ] ProfileOverview kết nối `StudyProgressService` (daily streak, mastered count, weekly chart)
- [ ] Home: badge Mastered/Learning phản ánh từ `StudyProgressService.isMastered()`
- [ ] Biểu đồ tiến trình hàng tuần trên Profile

### ⚙️ Settings hoàn thiện
- [ ] Daily Goal: cho phép chọn số từ mục tiêu/ngày (5, 10, 15, 20)
- [ ] Notification: nhắc nhở học tập hàng ngày (`flutter_local_notifications`)
- [ ] Language preference (UI tiếng Việt / tiếng Anh)

### 🎯 Quiz nâng cao
- [ ] Chọn số câu hỏi (10, 15, 20, 25)
- [ ] Filter theo difficulty (Medium / Hard)
- [ ] Filter theo type (meaning, synonym, antonym, fill_blank, definition)
- [ ] Lịch sử các lần làm quiz (danh sách kết quả)
- [ ] Leaderboard cá nhân (điểm cao nhất)

---

## 🚀 Phase 3 — Mở rộng nội dung (v1.2.0)

### 📚 Vocabulary mở rộng
- [ ] Mở rộng từ 36 → 500+ từ vựng (Oxford 3000)
- [ ] Phân loại theo level: A1, A2, B1, B2
- [ ] Thêm từ loại (noun, verb, adj, adv)
- [ ] Bookmark / Favorite từ vựng

### 🗂️ Deck Management
- [ ] Tạo deck tùy chỉnh
- [ ] Sửa / xóa deck
- [ ] Import deck từ file CSV/JSON
- [ ] Chia sẻ deck qua link

### 🔊 Audio nâng cao
- [ ] Phát âm cả câu ví dụ (không chỉ từ đơn)
- [ ] Tốc độ phát âm tùy chỉnh (slow / normal / fast)
- [ ] Giọng đọc tùy chọn (US / UK / AU)

---

## 🌟 Phase 4 — Tính năng cao cấp (v2.0.0)

### 🔥 Backend & Sync
- [ ] Chuyển từ mock auth sang Firebase Authentication
- [ ] Cloud Firestore lưu tiến trình học
- [ ] Đồng bộ dữ liệu đa thiết bị
- [ ] Google Sign-In / Apple Sign-In

### 🏆 Gamification
- [ ] Hệ thống XP + Level
- [ ] Achievement badges (Streak 7 ngày, 100 từ mastered, ...)
- [ ] Daily challenge
- [ ] Leaderboard toàn cầu

### 📈 Analytics
- [ ] Dashboard học tập chi tiết
- [ ] Heat map ngày học
- [ ] Phân tích điểm yếu (từ hay sai nhất)
- [ ] Xuất báo cáo PDF

### 🤖 AI Integration
- [ ] Gợi ý từ vựng dựa trên điểm yếu
- [ ] Tạo câu ví dụ cá nhân hóa
- [ ] Chatbot luyện hội thoại

---

## 🐛 Bugs đã biết

| # | Mô tả | Mức độ | Trạng thái |
|---|---|---|---|
| 1 | Daily Goal chỉ hiển thị SnackBar, chưa có logic | Low | ⚠️ Known |
| 2 | Notification Settings chỉ hiển thị SnackBar | Low | ⚠️ Known |
| 3 | ProfileOverview dùng dữ liệu hardcode | Medium | ⚠️ Known |
| 4 | Avatar trên Home luôn hiển thị "A" cố định | Low | ⚠️ Known |

---

## 📋 Quy ước ưu tiên

| Ký hiệu | Ý nghĩa |
|---|---|
| ✅ | Đã hoàn thành |
| ⚠️ | Một phần / Có vấn đề |
| 🔜 | Ưu tiên cao — làm tiếp |
| 💡 | Ý tưởng — chưa quyết định |
| ❌ | Hủy bỏ |

---

<p align="center">
  <em>Cập nhật roadmap thường xuyên theo tiến độ phát triển thực tế.</em>
</p>
