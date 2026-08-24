# yonda-app

> Flutter Cross-Platform Mobile Client & CarPlay Guide for Yonda (`yonda.fm` / `yonda.wiki`).

## Overview

`yonda-app` is the mobile runtime for the **Invisible Passenger** experience. It runs unobtrusively in the background or surfaces as a floating overlay / CarPlay player, broadcasting location-triggered contextual stories, local histories, and cultural narratives.

## Features

- **Background Geolocation Tracking**: Low-power battery-optimized geofencing using `geolocator`.
- **Preemptive Offline Caching**: Bounding-box cache manager that pre-fetches stories along the projected travel trajectory.
- **Pluggable Audio Engine**: Seamless fallback from ElevenLabs cloud neural voice streaming to on-device `flutter_tts` in dead-zones.
- **Theme Multi-Selection**: Mix and match themes (Indigenous Lore, Regional History, Spooky Lore, Culinary Trails).

## Getting Started

```bash
# Get Flutter dependencies
flutter pub get

# Run on connected device or simulator
flutter run
```
