# Flutter Development Standards - ChitPass Project

## Architecture & State Management
- **Architecture:** Follow Clean Architecture (Data, Domain, Presentation layers).
- **State Management:** Use the BLoC pattern with the `flutter_bloc` library.
- **Structure:** Use a multi-module approach for features. Separate UI (Widgets/Screens), Logic (BLoCs), and Data (Repositories/Models).

## UI & Theming
- **Reference File:** Always refer to `main_ui_design.html` for UI/UX guidance.
- **Theme:** 
  - Primary Color: Purple (#6c5ce7)
  - Background: Off-white/Light Gray (#f2f2f7)
  - Font: SF Pro Display / System Sans-serif
- **Colors:**
  - **Never** use raw `Color(0xFF...)` hex values directly in widgets.
  - Always reference colors from `lib/core/themes/app_colors.dart` via `AppColors.lightColorScheme` or `AppColors.darkColorScheme`.
  - Access at runtime via `Theme.of(context).colorScheme` or the `context.colorScheme` extension.
  - Example: use `colorScheme.primary`, `colorScheme.surface`, `colorScheme.error`, etc.
- **Typography:**
  - **Never** define inline `TextStyle` with hardcoded sizes or weights.
  - Always use styles from Flutter's `TextTheme` (defined in `text_theme.dart`).
  - Access at runtime via `Theme.of(context).textTheme` or the `context.textTheme` extension.
  - Example: use `textTheme.headlineMedium`, `textTheme.bodyLarge`, `textTheme.labelSmall`, etc.
  - Customize only via `.copyWith(color: colorScheme.primary)` — never override `fontSize` or `fontWeight` directly.
- **Components:** Use custom rounded buttons (10-18px radius) and card-based layouts as defined in the HTML CSS.

## Coding Standards
- **Principles:** Strictly adhere to SOLID principles and Clean Code.
- **Widgets:** Prefer Composition over Inheritance. Break large screens into smaller, reusable private `_Stateless` widgets.[cite: 1]
- **Naming:** Follow official Flutter/Dart lint rules (PascalCase for classes, camelCase for variables).
- **Automation:** Write code that is easily testable (Dependency Injection via GetIt or constructor injection).[cite: 1]