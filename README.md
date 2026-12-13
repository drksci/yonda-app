# yonda-app

> Flutter Cross-Platform Mobile Client & CarPlay Guide for Yonda (`yonda.fm` / `yonda.wiki`).

<p align="center">
  <a href="https://drksci.com"><picture><source media="(prefers-color-scheme: dark)" srcset="https://drksci.com/badge/by-drksci-dark.svg"><img src="https://drksci.com/badge/by-drksci.svg" alt="by drksci" height="20"></picture></a>
</p>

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

## Support

Yonda tells drivers the stories of the road they are on. The goal is the first full drive with stories read aloud along the way, and every story read by a neural voice costs a little. Shout a beer and it becomes a story about somewhere.

<p><a href="https://ko-fi.com/Z6F22BJVPR"><picture><source media="(prefers-color-scheme: dark)" srcset="https://drksci.com/badge/shout-a-beer-dark.svg"><img src="https://drksci.com/badge/shout-a-beer.svg" alt="Shout a beer on Ko-fi" height="20"></picture></a></p>
