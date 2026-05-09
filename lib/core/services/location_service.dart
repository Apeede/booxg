import 'package:geolocator/geolocator.dart';

import '../../data/models/common/location_model.dart';

class LocationService {
  Future<LocationModel?> requestCurrentLocation() async {
    final hasPermission = await _ensurePermission();
    if (!hasPermission) {
      return null;
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return LocationModel(
      latitude: position.latitude,
      longitude: position.longitude,
      address:
          'Lat ${position.latitude.toStringAsFixed(4)}, '
          'Lng ${position.longitude.toStringAsFixed(4)}',
      city: null,
      state: null,
      country: null,
      postalCode: null,
    );
  }

  Future<bool> _ensurePermission() async {
    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return false;
    }

    return await Geolocator.isLocationServiceEnabled();
  }
}
