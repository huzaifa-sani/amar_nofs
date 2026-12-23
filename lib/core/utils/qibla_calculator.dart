import 'dart:math' as math;

import 'package:cubit_template/core/constants/app_constants.dart';

class QiblaCalculator {
  const QiblaCalculator({
    this.latitude = AppConstants.dhakaLatitude,
    this.longitude = AppConstants.dhakaLongitude,
  });

  final double latitude;
  final double longitude;

  double bearingFromNorth() {
    final lat1 = _rad(latitude);
    final lat2 = _rad(AppConstants.makkahLatitude);
    final dLon = _rad(AppConstants.makkahLongitude - longitude);
    final y = math.sin(dLon);
    final x = math.cos(lat1) * math.tan(lat2) - math.sin(lat1) * math.cos(dLon);
    final bearing = _deg(math.atan2(y, x));
    return (bearing + 360) % 360;
  }

  double _rad(double degree) => degree * math.pi / 180;
  double _deg(double radian) => radian * 180 / math.pi;
}
