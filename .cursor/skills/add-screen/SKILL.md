---
name: add-screen
description: Use when asked to add a new screen or page to the app
---
When adding a new screen:
1. Create screen in lib/features/<feature>/screens/<name>_screen.dart
2. Create provider in lib/features/<feature>/providers/<name>_provider.dart
3. Add route in lib/core/router.dart
4. Create widget test in test/features/<feature>/<name>_screen_test.dart
5. Export through the feature barrel file
