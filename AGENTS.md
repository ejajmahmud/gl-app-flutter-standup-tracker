# Standup Tracker — Agent Context

## Project
Daily standup tracker Flutter web app.
Team members log: what they did, what they'll do, any blockers.

## Stack
- Flutter 3.44.0 / Dart 3.10+
- State management: Riverpod
- Routing: go_router
- UI: Material 3

## Folder structure
lib/
  features/
    standup/
      models/
      providers/
      screens/
      widgets/
  core/
    theme/
    constants/

## Conventions
- All models must have fromJson/toJson
- Every screen has a test in test/
- Use const constructors wherever possible
- No force-unwrap (!) without a justifying comment
- Conventional commits: feat:, fix:, chore:, docs:
