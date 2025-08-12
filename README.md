# Learning App - Spaced Repetition Platform

A scalable, cross-platform spaced repetition learning platform built with Flutter, implementing the Free Spaced Repetition Scheduler (FSRS) algorithm.

## Architecture

This project follows a **Modular, Feature-First Clean Architecture** combining:
- Clean Architecture principles (Presentation, Domain, Data layers)
- Feature-First project structure for scalability
- Riverpod for dependency injection and state management
- Drift for type-safe database operations

## Key Features

- **Content-Agnostic Design**: Supports any subject matter through flexible NoteTypes
- **FSRS Algorithm**: Advanced spaced repetition scheduling for optimal learning
- **Cross-Platform**: Single codebase for mobile, desktop, and web
- **Anki Import**: ETL process for importing .apkg files
- **Responsive UI**: Adaptive interface for all screen sizes
- **Gamification**: Multi-layered motivation system with streaks, XP, and badges

## Project Structure

```
lib/
├── core/                    # Cross-cutting concerns
│   ├── db/                  # Database configuration (Drift)
│   ├── di/                  # Dependency injection (Riverpod)
│   ├── entities/            # Core business entities
│   └── navigation/          # Centralized routing
├── features/                # Feature modules
│   ├── 01_onboarding/
│   ├── 02_authentication/
│   ├── 03_deck_management/
│   └── 04_study_session/
└── shared/                  # Shared UI components
    ├── theme/
    └── widgets/
```

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Generate code:**
   ```bash
   flutter packages pub run build_runner build
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## Database Schema

The app uses a content-agnostic relational schema:
- **Subjects** → **Decks** → **Cards**
- **NoteTypes** define field schemas
- **Notes** contain actual content
- **CardTemplates** generate cards from notes
- **FSRS scheduling** tracks learning progress

## FSRS Implementation

The Free Spaced Repetition Scheduler provides:
- Personalized difficulty and stability tracking
- Optimized review intervals
- User-configurable retention rates
- Superior efficiency vs. traditional SM-2

## Contributing

This project is designed for extensibility. New subjects can be added by:
1. Creating appropriate NoteTypes
2. Defining CardTemplates
3. No code changes required

## License

MIT License - see LICENSE file for details.