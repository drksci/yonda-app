# Apple CarPlay & Android Auto Integration

Yonda provides a driver-safe, minimalist audio console for vehicle dashboards.

## Architecture

- Utilizes `flutter_carplay` template handlers.
- Primary vehicle map displays regular navigation (Apple Maps / Google Maps).
- Yonda renders as the primary background audio session and overlay banner on geofence encounters.
- Driver controls are restricted to simple large touch targets: Play/Pause, Next Story, and Theme Toggle.
