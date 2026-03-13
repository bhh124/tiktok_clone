# TikTok UI Clone — Flutter

A pixel-close TikTok interface replica built with Flutter. Great for portfolios or as a foundation for your own short-video app.

## Features

- **For You Feed** — Vertical `PageView` scroll with gradient video placeholders, follow button, like/comment/share actions, and spinning vinyl disc
- **Bottom Navigation** — TikTok-style nav with the iconic dual-color Add button
- **Profile Screen** — Avatar, stats (following/followers/likes), bio, link, and a 3-tab grid (Videos / Liked / Saved)
- **Comments Sheet** — `DraggableScrollableSheet` with live comment list, like toggle per comment, and a send-comment input
- **Discover / Inbox** — Bonus screens for navigation completeness

## Folder Structure

```
lib/
├── main.dart
├── models/
│   └── video_model.dart       # VideoModel + sample data
└── screens/
    ├── home_screen.dart        # HomeScreen + bottom nav + Explore + Inbox
    ├── feed_screen.dart        # For You feed + side actions
    ├── comments_sheet.dart     # Comments bottom sheet
    └── profile_screen.dart     # Profile page
```

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run on a connected device or simulator
flutter run

# Build for macOS (desktop)
flutter build macos

# Build for iOS
flutter build ios
```

## Requirements

- Flutter 3.10+
- Dart 3.0+

## Customization Tips

- Replace gradient containers in `feed_screen.dart` with real `video_player` widgets
- Swap hardcoded `sampleVideos` in `video_model.dart` with an API feed
- Add `provider` or `riverpod` for state management at scale
- Implement real auth and use a backend (e.g. Firebase or Supabase)
