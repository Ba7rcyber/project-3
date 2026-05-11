# Profile App — Flutter

A clean, single-screen mobile profile app built with Flutter.

## Structure

```
profile_app/
├── lib/
│   ├── main.dart            # App entry point & MaterialApp config
│   └── profile_screen.dart  # Full profile UI (all widgets)
└── pubspec.yaml
```

## Screens & Widgets

| Widget | Purpose |
|---|---|
| `ProfileApp` | Root app, theme config |
| `ProfileScreen` | Main `CustomScrollView` with `SliverAppBar` |
| `_HeroHeader` | Teal header with avatar, name, wave clip |
| `_WaveClipper` | Custom `CustomClipper<Path>` wave transition |
| `_StatsRow` / `_StatCard` | 3-column metric cards |
| `_SectionCard` | Reusable titled card container |
| `_Tag` | Coloured skill pill |
| `_ContactRow` | Icon + label + value contact row |
| `_GalleryThumb` | Coloured square work thumbnail |

## Running

```bash
# 1. Install dependencies
flutter pub get

# 2. Run on a connected device or simulator
flutter run

# 3. Build release APK
flutter build apk --release
```

## Customising

- **Colours** — all brand colours are `static const` at the top of `ProfileScreen`
- **Content** — edit the hardcoded strings/lists directly in `profile_screen.dart`
- **Gallery** — swap the emoji labels in `_gallery` for `Image.asset()` widgets once you add real images to `assets/`

## Dependencies

| Package | Version | Why |
|---|---|---|
| `flutter` | SDK | Core framework |
| `google_fonts` | ^6.1.0 | Optional — swap `TextStyle` font if desired |
