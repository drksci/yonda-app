import 'dart:math';
import '../models/point_of_interest.dart';

class GeofenceManager {
  final double defaultTriggerRadiusMeters = 350.0;
  final Set<String> _recentlyTriggeredIds = {};

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const double earthRadius = 6371000; // meters
    final double dLat = _toRadians(lat2 - lat1);
    final double dLon = _toRadians(lon2 - lon1);

    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) * cos(_toRadians(lat2)) *
        sin(dLon / 2) * sin(dLon / 2);
    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  double _toRadians(double degree) => degree * (pi / 180);

  PointOfInterest? checkGeofenceBreach(
    double currentLat,
    double currentLng,
    List<PointOfInterest> cachedPOIs,
  ) {
    for (final poi in cachedPOIs) {
      if (_recentlyTriggeredIds.contains(poi.id)) continue;

      final double distance = calculateDistance(currentLat, currentLng, poi.latitude, poi.longitude);
      if (distance <= defaultTriggerRadiusMeters) {
        _recentlyTriggeredIds.add(poi.id);
        return poi;
      }
    }
    return null;
  }

  void resetHistory() {
    _recentlyTriggeredIds.clear();
  }
}
