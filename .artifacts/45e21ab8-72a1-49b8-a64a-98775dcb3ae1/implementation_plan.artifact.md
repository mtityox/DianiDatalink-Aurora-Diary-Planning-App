# Implementation Plan - Final Branding & Root Navigation

This plan finalizes the app's public branding and implements a persistent root navigation system using `go_router`'s `StatefulShellRoute`.

## Proposed Changes

### [Branding]

#### [MODIFY] [AndroidManifest.xml](file:///C:/Users/mtityo/Documents/APPS/offline_diary/android/app/src/main/AndroidManifest.xml)
Update the app's display name to **"Diani Aurora Diary"**.

### [Navigation & Dashboard]

#### [NEW] [main_dashboard_screen.dart](file:///C:/Users/mtityo/Documents/APPS/offline_diary/lib/features/dashboard/presentation/main_dashboard_screen.dart)
Create a new feature-level screen that acts as the shell for the application.
- Uses `StatefulNavigationShell` for branch management.
- Implements a luxury `NavigationBar` styled with `AppColors.surfaceDark` and `AppColors.accentIndigo`.
- Persistence enabled via `indexedStack`.

#### [MODIFY] [app_router.dart](file:///C:/Users/mtityo/Documents/APPS/offline_diary/lib/core/router/app_router.dart)
Refactor the routing structure to use `StatefulShellRoute.indexedStack`.
- **Branch 0 (Diary):** Includes `/diary` and sub-route `/diary/new`.
- **Branch 1 (Tasks):** `/tasks`.
- **Branch 2 (Categories):** `/categories`.
- Set `initialLocation` to `/diary`.

## Verification Plan

### Automated Tests
- Verify successful compilation with the new routing structure.
- Ensure all previously implemented screens are still accessible via their respective branches.

### Manual Verification
- Launch the app and confirm the label in the app drawer is "Diani Aurora Diary".
- Navigate between Diary, Tasks, and Categories using the bottom bar.
- Verify that switching tabs preserves the state of the screens (e.g., scroll position or input text).
- Confirm the Bottom Navigation Bar visual style matches the luxury design tokens (no elevation, specific colors).
