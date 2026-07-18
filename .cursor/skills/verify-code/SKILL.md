---
name: verify-code
description: Use when asked to verify, review or audit any dart file or feature for correctness and convention compliance
---

When verifying a file or feature:

1. Check all fields have explicit types — no dynamic, no var
2. Check null safety — nullable fields use ?, no force-unwrap (!) without comment
3. Check const constructors are used wherever possible
4. Check business logic is NOT inside widget files
5. Check file is in the correct folder per structure conventions
6. Check fromJson/toJson exist on all models
7. Check copyWith, ==, hashCode, toString exist on all models
8. Check Riverpod is used for state — no setState except trivial UI
9. Check every public class has a dartdoc comment
10. Check conventional commit message is suggested for this change

After checking, produce a report:
### Verification Report: [filename]
✅ Passed: [list what is correct]
⚠️ Issues: [list what needs fixing]
🔧 Fixed: [list what was auto-fixed]

Auto-fix any issues found unless they require a design decision.
