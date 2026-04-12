# Lavender Signup — Flutter onboarding & registration UI

A Flutter app focused on **polished first-run experiences**: two complementary account-creation flows with a shared design language (purple accents, lavender gradients, and consistent typography). It is built as a small, layered UI codebase you can extend with real auth or navigation into the rest of your product.

## What it does

The app opens on a **clean “Create Account”** screen with email, phone, and password fields. Password rules update as the user types (length, numbers, matching confirmation). A second screen offers a **lavender gradient** variant with country-code selection for phone input and stricter password hints (uppercase, special characters). Users can move between the two flows with the app bar / back affordances—useful when you are comparing layouts or A/B testing visuals without changing business logic.

An **onboarding** module (`OnboardingScreen`) demonstrates page-indexed copy and a step indicator pattern (`1/n` plus Skip), backed by simple UI models so you can grow multi-step tours later.

## Project structure (high level)

| Area | Role |
|------|------|
| `lib/core/` | Colors, text styles, button styles, shared widgets (`AppTextField`, rich text helpers), and UI constants |
| `lib/presentation/auth/` | Signup screens and form widgets (purple vs lavender themes) |
| `lib/presentation/onboarding/` | Onboarding shell, page widget, header with progress |
| `lib/presentation/ui_model/` | Lightweight models (e.g. page title + description) |
| `lib/onboarding_app.dart` | `MaterialApp` entry: theme, home route |

## Tech stack

- **Flutter** (Dart SDK `^3.10.7`)
- **Material** components — no extra state-management packages; forms use `FormState` and local `StatefulWidget` state

## Getting started

Prerequisites: [Flutter SDK](https://docs.flutter.dev/get-started/install) on your PATH.

```bash
git clone https://github.com/Amrahmed17-cmd/lavender-signup-flutter.git
cd lavender-signup-flutter
flutter pub get
flutter run
```

Run on a connected device, emulator, or `chrome` / `windows` if enabled for your project.

## Customization ideas

- Point `home` at `OnboardingScreen` for a walkthrough-first launch, or keep the current signup-first entry.
- Wire `FormState.validate()` and submission to your API; swap placeholders for real terms / privacy URLs in the form footers.
- Expand `AppUiConstants.onboardingPages` with more `PageUiModel` entries and hook `PageHeader` / `OnboardingPage` to a `PageController` for swipe navigation.

## License

This repository is provided as-is for learning and reuse in your own projects. Add a `LICENSE` file if you need a specific terms for distribution.
