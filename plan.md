# 📘 Diary App (Android Offline) — System Design Plan

## 🧠 1. System Design Overview

### 🎯 Objective
Build a **modern, offline-first Android diary app** packaged as an APK, designed for personal use but scalable to multi-user/commercial deployment.

### 🧩 Core Characteristics
- Offline-first (no internet dependency)
- Fast, lightweight (optimized for mid-range devices like Redmi 9T)
- Secure and private
- Modern, minimal, luxury UI
- Extensible architecture for future features

---

## 🧱 2. Recommended Tech Stack

### 🧩 Core Technologies
- **Language:** Kotlin
- **IDE:** Antigravity IDE
- **UI Framework:** Jetpack Compose
- **Database:** Room (SQLite)
- **AI Assistant:** Gemini Pro (for code generation & refactoring)

---

## ⚙️ 3. Supporting Libraries

- **Room** → Local database abstraction
- **WorkManager** → Background jobs & reminders
- **AlarmManager** → Exact-time notifications
- **Navigation Compose** → Screen navigation
- **Material 3** → UI components
- **Lifecycle + ViewModel** → State management

---

## 🏗️ 4. App Architecture

### Pattern: MVVM (Model-View-ViewModel)
UI (Jetpack Compose)
↓
ViewModel (Business Logic)
↓
Repository Layer
↓
Room Database (SQLite)

### Benefits:
- Separation of concerns
- Scalable & testable
- Easy to extend for cloud sync later

---

## 📦 5. Feature Modules

### 📖 Diary Module
- Create, edit, delete entries
- Timestamped entries
- Mood tagging (emoji-based)
- Optional rich text (future)

---

### ✅ Tasks Module
- Create tasks
- Due dates
- Mark complete/incomplete
- Link tasks to diary entries

---

### 🗂️ Categories Module
- Default categories (Work, Personal, Ideas)
- Custom category creation
- Color-coded tags

---

### 🔔 Notification Module
- Daily diary reminder
- Task deadline alerts
- Custom reminder scheduling

---

## 🎨 6. UI/UX Design (Premium Feel)

### ✨ Design Style
- Minimal
- Soft luxury
- Smooth animations
- Playful micro-interactions

---

### 🌈 Color System

| Element        | Color Code |
|----------------|-----------|
| Background     | #0F172A   |
| Primary Accent | #6366F1   |
| Secondary      | #F59E0B   |
| Text           | #F8FAFC   |

---

### 🔤 Typography
- Headings → Bold, spacious
- Body → Clean, readable
- Fonts → Inter / Google Sans

---

## 📱 7. Screen Design (Full UI Plan)

### 🏠 Home Screen (Dashboard)
- Greeting message
- Current date
- Summary cards:
  - Total entries
  - Pending tasks
- Quick actions:
  - Add entry
  - Add task

---

### 📖 Diary List Screen
- Scrollable list (RecyclerView/Compose LazyColumn)
- Entry cards:
  - Title
  - Preview
  - Date
  - Mood emoji

---

### ✍️ Add/Edit Entry Screen
- Title input
- Content editor
- Mood selector
- Save button (floating)

---

### ✅ Tasks Screen
- Checklist layout
- Grouped by category
- Swipe to delete
- Long press to edit

---

### 🗂️ Categories Screen
- Tag-style chips
- Add/remove categories
- Color picker

---

### 🔔 Notification Settings Screen
- Enable/disable reminders
- Time picker
- Task alerts toggle

---

## 🔔 8. Notification Design

### 📅 Types

#### Daily Reminder
- “Don’t forget to write today ✍️”

#### Task Reminder
- “Task due: [Task Name]”

---

### ⚙️ Implementation
- **WorkManager** → recurring notifications
- **AlarmManager** → precise alerts

---

## 🔐 9. Future Features (Scalable Architecture)

### 👤 Authentication System
*(Optional for future multi-user version)*

- Login/Register
- Local authentication (offline first)
- Biometric unlock (fingerprint/face)

---

### 🛂 Role-Based Access (RBA)
- Admin
- Standard User
- Guest

---

### ☁️ Cloud Sync (Future)
- Firebase / Supabase integration
- Multi-device sync
- Backup & restore

---

### 🔒 Security Enhancements
- Database encryption (SQLCipher)
- App lock (PIN/biometric)

---

### 🤖 AI Features
- Mood analysis
- Smart writing prompts
- Auto summaries

---

### 📤 Export & Backup
- Export as PDF
- Local backup file
- Import/restore functionality

---

## 📦 10. APK Packaging

### Steps:
1. Build APK in Antigravity IDE
2. Locate output:app/build/outputs/apk/debug/app-debug.apk
3. Transfer to device
4. Enable “Install unknown apps”
5. Install APK

---

## 🚀 11. Development Phases

### 🟢 Phase 1 (MVP)
- Diary entries CRUD
- Local database
- Basic UI

---

### 🟡 Phase 2
- Tasks module
- Categories
- UI polish

---

### 🔵 Phase 3
- Notifications
- Animations
- UX improvements

---

### 🔴 Phase 4 (Future Expansion)
- Authentication
- Cloud sync
- AI features

---

## 🤖 12. Gemini Pro Usage Strategy

### Suggested Prompts:

- “Generate Room database for diary, tasks, categories”
- “Create Jetpack Compose UI for diary list screen”
- “Implement WorkManager for daily reminder notifications”
- “Build MVVM structure for offline diary app”

---

## 🎯 13. Key Design Principles

- Keep it simple first
- Build offline-first
- Design for performance
- Ensure scalability
- Focus on user experience

---

## ✅ Final Notes

This app is designed to:
- Work fully offline
- Feel premium and modern
- Be extensible into a full commercial product

---

