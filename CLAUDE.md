# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
flutter pub get          # Install dependencies
flutter run              # Run on connected device/emulator
flutter analyze          # Lint (uses flutter_lints)
dart format lib/         # Format code
flutter test             # Run all tests
flutter test test/foo_test.dart  # Run a single test
flutter clean            # Clear build artifacts
```

## Architecture

3-layer architecture: **Core → Data → Screens**

```
lib/
├── core/
│   ├── constants/api_constants.dart     # Base URL, API key, endpoint builders
│   └── network/
│       ├── dio_client.dart              # Dio instance with interceptors & timeouts
│       └── api_error.dart              # Domain exception with Spanish user messages
├── data/
│   ├── repository.dart                  # Single data-access class
│   └── model/
│       ├── superhero_response.dart      # Search response wrapper
│       └── superhero_detail_response.dart  # Hero + PowerStatsResponse models
└── screens/
    ├── superhero_search_screen.dart     # Search UI (StatefulWidget + FutureBuilder)
    └── superhero_detail_screen.dart     # Detail screen (not yet implemented)
```

### Data flow

`TextField.onChanged` → `Repository.fetchSuperheroInfo(name)` → `DioClient.get(...)` → JSON parsed into `SuperheroResponse` → `FutureBuilder` renders result.

Errors propagate as `ApiError` (thrown in `repository.dart`, caught in the screen's `FutureBuilder` error branch).

### Key patterns

- **Repository** accepts an optional `DioClient` for testing: `Repository({DioClient? dioClient})`.
- Screens instantiate `Repository()` directly — no DI container or state management library.
- State is managed with `setState` + `FutureBuilder<SuperheroResponse>`.
- Error messages are in Spanish; `ApiError.fromDioError()` translates Dio exceptions into user-friendly strings.
- `DioClient` validates `statusCode < 500` so 4xx errors reach the repository for specific handling.
