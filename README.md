# sample_app

Sample Flutter application to demonstrate **state management**, **dependency injection**, **adaptive UI**, and **clean project structure** for mobile and web.

## Arch

- **Riverpod**: State management and dependency injection for global and feature-specific states.  

- **GoRouter**: Declarative navigation for web and mobile with route protection and redirects.

## Project Structure

```
lib/
├─ app.dart # App entry, configures theme and router
├─ main.dart # Main entry point
├─ data/ # Data layer: repositories, API clients
│ └─ login_repository.dart
├─ design/ # Theme, colors, images
│ ├─ theme.dart
│ ├─ colors.dart
│ └─ images.dart
├─ shared/ # Shared helpers and global providers
│ ├─ breakpoints.dart # Adaptive layout helpers
│ └─ providers/
│ ├─ auth_provider.dart
│ └─ router_provider.dart
├─ ui/
│ ├─ adaptive/ # Adaptive widgets (Scaffold, TextField, Buttons)
│ │ ├─ adaptive_scaffold.dart
│ │ └─ adaptive_text_field.dart
│ └─ screens/ # App screens (login, home, settings, etc)
│ ├─ login/
│ │ ├─ login_screen.dart
│ │ ├─ login_form.dart
│ │ └─ login_provider.dart
│ ├─ home/
│ │ └─ home_screen.dart
│ └─ settings/
│ └─ settings_screen.dart
assets/ # Images, fonts, and other static assets
```


## Features

- Adaptive UI for **mobile, tablet, and web** using `AdaptiveScaffold` and `AdaptiveTextField`.  
- State management with **Riverpod**.  
- Routing with **GoRouter**, including **protected routes** (private vs public).  
- Login flow with **mock repository** and **global auth state**.
