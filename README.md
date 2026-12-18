# StudyPilot - T3: State Management, Forms and Dynamic Data

**Internship:** Megsyra Solutions - App Development (26T-M2-AD)
**Task:** T3 - Implement state management with forms, validation and dynamic data
**Output:** Interactive app module
**Project:** P03 - AI-Powered Student Productivity App

## Overview

T3 turns StudyPilot's task list into a working, interactive module. Tasks are now created, edited, completed and deleted by the user, and every screen updates automatically from one shared state.

## Features

- **State management:** `TaskController` (a `ChangeNotifier`) holds all task data; screens rebuild with `ListenableBuilder`
- **Task form** (create and edit) with validation:
  - Title is required and at least 3 characters
  - Subject must be chosen from a dropdown
  - Due date and time must be picked (date and time pickers)
  - Priority selector and optional notes (max 200 characters)
- **Dynamic data:** Home stats (due today, pending, completed), upcoming tasks and the Progress screen (overall and per-subject completion) are all calculated from the live task list
- Search and filter (All, Pending, Done)
- Tap the circle to complete a task, swipe left to delete with Undo
- Task detail screen with edit, delete and mark done or pending

## Project structure

```
lib/
  app/             # app, theme, routes, auth_gate, main_shell
  core/
    models/        # TaskItem, AppUser, StudentSummary
    state/         # TaskController (state management)
    services/      # AuthService (from T2)
    utils/         # Validators, date formatting
    widgets/       # Reusable components
  features/
    onboarding/ auth/ home/ tasks/ progress/ assistant/ profile/ mentor/
```

## How to run

```bash
flutter pub get
flutter run
```

Demo login: `student@demo.com` / `123456` or `mentor@demo.com` / `123456`.

## Screenshots

Add your screenshots to a `screenshots/` folder (Home, Tasks list, new task form with validation errors, task detail, Progress).

## What comes next

- T4: REST API integration
- T5: offline storage, notifications and background sync
- T6: AI feature, testing and release build

## Author

Add your name and college here.

## AI assistance

This project was built with AI assistance (Claude by Anthropic), as permitted by the internship guidelines. I ran, tested and customised the code myself.
