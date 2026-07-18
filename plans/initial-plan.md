# Standup Tracker MVP Build Plan

## Current State
- Only `lib/main.dart` (default counter app) and `test/widget_test.dart` exist
- All dependencies already declared in [`pubspec.yaml`](pubspec.yaml): `flutter_riverpod ^2.5.1`, `riverpod_annotation ^2.3.5`, `go_router ^14.2.7`, `uuid ^4.4.0`, `build_runner ^2.4.9`, `riverpod_generator ^2.4.0`
- No feature folders exist yet

## Target File Structure

```
lib/
  main.dart                          ← rewrite: ProviderScope + GoRouter
  core/
    router/
      app_router.dart                ← GoRouter with 2 routes
    theme/
      app_theme.dart                 ← Material 3 ColorScheme
  features/
    standup/
      models/
        standup.dart                 ← Standup model + fromJson/toJson
      providers/
        standup_provider.dart        ← @riverpod Notifier<List<Standup>>
        standup_provider.g.dart      ← generated (build_runner)
      screens/
        standup_list_screen.dart
        add_standup_screen.dart
      widgets/
        standup_card.dart

test/
  features/standup/screens/
    standup_list_screen_test.dart
    add_standup_screen_test.dart
```

## Step-by-Step Plan

### Step 1 — Standup Model
**File:** `lib/features/standup/models/standup.dart`

Immutable class with all 6 fields. Uses `uuid` for ID generation in a factory constructor.

```dart
class Standup {
  final String id;
  final String memberName;
  final String didYesterday;
  final String doingToday;
  final String blockers;
  final DateTime createdAt;

  const Standup({...});
  factory Standup.create({...});   // generates UUID, sets createdAt: now
  factory Standup.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson();
}
```

### Step 2 — Riverpod Provider
**File:** `lib/features/standup/providers/standup_provider.dart`

Uses `@riverpod` annotation (code-gen style, Riverpod 2.x `Notifier`). Manages an in-memory `List<Standup>`. Exposes `addStandup(Standup)`.

```dart
@riverpod
class StandupList extends _$StandupList {
  @override
  List<Standup> build() => [];

  void addStandup(Standup standup) {
    state = [...state, standup];
  }
}
```

Run `flutter pub run build_runner build --delete-conflicting-outputs` after to generate `standup_provider.g.dart`.

### Step 3 — Router
**File:** `lib/core/router/app_router.dart`

GoRouter with two named routes:
- `/` → `StandupListScreen` (name: `standupList`)
- `/add` → `AddStandupScreen` (name: `addStandup`)

```dart
final router = GoRouter(routes: [
  GoRoute(path: '/', name: 'standupList', builder: (_, __) => const StandupListScreen()),
  GoRoute(path: '/add', name: 'addStandup', builder: (_, __) => const AddStandupScreen()),
]);
```

### Step 4 — StandupCard Widget
**File:** `lib/features/standup/widgets/standup_card.dart`

A `Card` widget displaying: member name, "Did Yesterday", "Doing Today", and "Blockers" fields. Uses `const` constructor.

### Step 5 — StandupListScreen
**File:** `lib/features/standup/screens/standup_list_screen.dart`

- `ConsumerWidget` watching `standupListProvider`
- `ListView` of `StandupCard` widgets (empty state message when list is empty)
- `FloatingActionButton` navigating to `/add`

### Step 6 — AddStandupScreen
**File:** `lib/features/standup/screens/add_standup_screen.dart`

- `ConsumerWidget` with a `Form` (`GlobalKey<FormState>`)
- 4 `TextFormField`s: Member Name, Did Yesterday, Doing Today, Blockers
- On submit: calls `ref.read(standupListProvider.notifier).addStandup(...)`, then `context.pop()`
- All fields validated (non-empty)

### Step 7 — Rewrite main.dart
**File:** `lib/main.dart`

Wrap `MaterialApp.router` in `ProviderScope`. Use `app_theme.dart` and `app_router.dart`.

```dart
void main() {
  runApp(const ProviderScope(child: StandupTrackerApp()));
}
```

### Step 8 — Theme
**File:** `lib/core/theme/app_theme.dart`

Material 3 `ThemeData` with a seed color (e.g. `Colors.indigo`).

### Step 9 — Tests
Per the AGENTS.md convention ("every screen has a test in test/"):
- `standup_list_screen_test.dart` — verifies empty state renders, FAB is present
- `add_standup_screen_test.dart` — verifies form fields render, submit validation works

### Step 10 — Replace widget_test.dart
Update or replace the default counter smoke test so it does not fail against the new `MyApp`.

## Data Flow Diagram

```mermaid
flowchart TD
    main["main.dart\n(ProviderScope + GoRouter)"]
    router["app_router.dart"]
    listScreen["StandupListScreen\n(ConsumerWidget)"]
    addScreen["AddStandupScreen\n(ConsumerWidget)"]
    provider["standupListProvider\n(Notifier)"]
    card["StandupCard"]
    model["Standup model"]

    main --> router
    router -->|"/ route"| listScreen
    router -->|"/add route"| addScreen
    listScreen -->|"watches"| provider
    addScreen -->|"calls addStandup"| provider
    provider -->|"holds List<Standup>"| model
    listScreen --> card
    card --> model
```

## Notes
- No persistence in this MVP (in-memory state only — resets on reload)
- `blockers` field is optional text; form field does not require non-empty validation
- `riverpod_annotation` code-gen requires running `build_runner` once after Step 2
