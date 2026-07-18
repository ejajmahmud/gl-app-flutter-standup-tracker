---
name: add-model
description: Use when asked to create a data model or entity class
---
When creating a model:
1. Create file in lib/features/<feature>/models/<name>.dart
2. Include all fields with explicit types
3. Add fromJson(Map<String, dynamic>) constructor
4. Add toJson() method
5. Add copyWith() method
6. Add == override and hashCode
7. Add toString() for debugging
