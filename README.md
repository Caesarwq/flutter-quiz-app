# Flutter Timed Quiz

A **time-based quiz module** built with Flutter. It was the quiz screen of a team-built e-learning mobile app: after a course, the student takes a short quiz where **faster correct answers earn more points**, then sees a detailed results screen.

## Features

- **Intro screen** with the quiz description and a *Start Quiz* button
- **10-second countdown per question** with an animated rounded progress bar. When the time runs out, the question is submitted automatically.
- **Shuffled answer options** on every question
- **Speed-based scoring:** a correct answer is worth `10 × (10 − ⌊seconds / 2⌋)` points (100 if answered within 2 s, down to 50). Wrong or missed answers score 0.
- **Results screen** with the total score out of the maximum and a green or red card for every question showing your answer and the correct answer
- Dark theme with purple accents

## How It Works

```
MainQuizPage ──(Navigator.push, awaits result)──► QuizPage  × N questions
      │                                               │
      │◄──── { selectedAnswer, correct, timeTaken } ──┘
      ▼
 ResultsPage  (score + per-question review)
```

`MainQuizPage` pushes one `QuizPage` per question and `await`s the result each page returns through `Navigator.pop`. It then adds up the score and opens `ResultsPage`.

## Project Structure

```
lib/
├── main.dart                         # App entry point
├── models/
│   └── quiz_question_template.dart   # QuizQuestion model (question, answers, correct answer, shuffle)
└── quiz/
    ├── main_quiz_page.dart           # Intro screen, question list, quiz flow & scoring
    ├── quiz_page.dart                # Question screen, countdown timer, answer buttons
    └── results_page.dart             # Score card & per-question review
assets/
└── quiz_img_1.png                    # Question avatar image
```

## Getting Started

**Requirements:** Flutter SDK with Dart 3.5 or newer

```bash
git clone https://github.com/Caesarwq/flutter-quiz-app.git
cd flutter-quiz-app
flutter pub get
flutter run
```

Run the tests:

```bash
flutter test
```

## Customizing Questions

The questions are currently a sample set defined in `lib/quiz/main_quiz_page.dart`. Add or edit `QuizQuestion` entries to change them:

```dart
QuizQuestion(
  question: 'Who founded Microsoft?',
  answers: ['Steve Jobs', 'Bill Gates', 'Elon Musk', 'Jeff Bezos'],
  correctanswer: 'Bill Gates',
),
```

## Dependencies

- [`flutter_rounded_progress_bar`](https://pub.dev/packages/flutter_rounded_progress_bar): countdown progress bar
- `cupertino_icons`

## Tech Stack

`Flutter` · `Dart` · `StatefulWidget` · `Timer` · `Navigator` (push / pop with results)
