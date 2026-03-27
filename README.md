# News App

A clean, modern Flutter news application built with **Clean Architecture** and **Cubit** state management. Browse top headlines by category, search for any topic, and read full article details — all wrapped in a polished blue-themed UI.

---

## Screenshots

<table>
  <tr>
    <td align="center"><b>Login</b></td>
    <td align="center"><b>Sign Up</b></td>
    <td align="center"><b>Home Feed</b></td>
    <td align="center"><b>Article Detail</b></td>
    <td align="center"><b>Search</b></td>
  </tr>
  <tr>
    <td><img src="img1.png" width="180"/></td>
    <td><img src="img2.png" width="180"/></td>
    <td><img src="img3.png" width="180"/></td>
    <td><img src="img4.png" width="180"/></td>
    <td><img src="img5.png" width="180"/></td>
  </tr>
</table>

---

## Features

- **Fake Auth** — any non-empty credentials let you in; passwords must match on sign-up
- **Top Headlines** — fetches live news from [NewsAPI](https://newsapi.org) (`/v2/top-headlines`)
- **Category Browsing** — All · Technology · Business · Sports · Health · Science · Entertainment
- **Search** — full-text search via `/v2/everything` with trending topic suggestions
- **Article Detail** — hero image, author, source, time-ago, and full description
- **Pull to Refresh** — swipe down on the feed to reload
- **Error State** — friendly retry UI when the network fails

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Dart 3 |
| Framework | Flutter |
| State Management | `flutter_bloc` — Cubit |
| Networking | `http` |
| Architecture | Feature-based Clean Architecture |
| API | [NewsAPI v2](https://newsapi.org) |

---

## Project Structure

```
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   └── app_colors.dart        # Color palette & gradients
│   └── theme/
│       └── app_theme.dart         # Material 3 theme
└── features/
    ├── auth/
    │   ├── cubit/
    │   │   ├── auth_cubit.dart
    │   │   └── auth_state.dart
    │   └── pages/
    │       ├── login_page.dart
    │       └── signup_page.dart
    └── news/
        ├── cubit/
        │   ├── news_cubit.dart
        │   └── news_state.dart
        ├── models/
        │   └── article_model.dart
        ├── repository/
        │   └── news_repository.dart
        └── pages/
            ├── home_page.dart
            └── article_detail_page.dart
```

---

## Getting Started

### 1. Clone the repo

```bash
git clone https://github.com/your-username/news_app.git
cd news_app
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Add your API key

Open `lib/features/news/repository/news_repository.dart` and replace the key:

```dart
static const String _apiKey = 'YOUR_NEWSAPI_KEY_HERE';
```

Get a free key at [https://newsapi.org/register](https://newsapi.org/register).

### 4. Run the app

```bash
flutter run
```

---

## API Endpoints Used

| Purpose | Endpoint |
|---|---|
| Category feed | `GET /v2/top-headlines?country=us&category={category}` |
| Search | `GET /v2/everything?q={query}&sortBy=publishedAt&language=en` |

---

## State Management Flow

```
UI  ──tap──►  Cubit  ──call──►  Repository  ──http──►  NewsAPI
 ▲                                                          │
 └──────────── BlocBuilder rebuilds ◄── emit(state) ◄──────┘
```

**Auth states:** `AuthInitial` → `AuthLoading` → `AuthAuthenticated` / `AuthError`

**News states:** `NewsInitial` → `NewsLoading` → `NewsLoaded` / `NewsError`

---

## License

MIT © 2025
