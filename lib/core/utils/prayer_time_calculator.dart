import 'dart:math' as math;

import 'package:cubit_template/core/constants/app_constants.dart';

class PrayerDayTimes {
  const PrayerDayTimes({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });

  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;
}

class PrayerTimeCalculator {
  const PrayerTimeCalculator({
    this.latitude = AppConstants.dhakaLatitude,
    this.longitude = AppConstants.dhakaLongitude,
    this.fajrAngle = 18,
    this.ishaAngle = 18,
    this.hanafiAsr = true,
  });

  final double latitude;
  final double longitude;
  final double fajrAngle;
  final double ishaAngle;
  final bool hanafiAsr;

  PrayerDayTimes calculate(DateTime date) {
    final local = DateTime(date.year, date.month, date.day);
    final timezone = date.timeZoneOffset.inMinutes / 60.0;
    final julian = _julianDate(local.year, local.month, local.day) - longitude / (15 * 24);

    double sunAngleTime(double angle, double time, {required bool ccw}) {
      final decl = _sunDeclination(julian + time);
      final noon = _midDay(julian + time);
      final t =
          (1 / 15.0) *
          _arccos(
            (-_sin(angle) - _sin(decl) * _sin(latitude)) /
                (_cos(decl) * _cos(latitude)),
          );
      return noon + (ccw ? -t : t);
    }

    double asrTime(double time) {
      final decl = _sunDeclination(julian + time);
      final factor = hanafiAsr ? 2.0 : 1.0;
      final angle = -_arccot(factor + _tan((latitude - decl).abs()));
      return sunAngleTime(angle, time, ccw: false);
    }

    var fajr = sunAngleTime(fajrAngle, 5 / 24, ccw: true);
    var sunrise = sunAngleTime(0.833, 6 / 24, ccw: true);
    var dhuhr = _midDay(julian + 12 / 24);
    var asr = asrTime(13 / 24);
    var sunset = sunAngleTime(0.833, 18 / 24, ccw: false);
    var maghrib = sunset;
    var isha = sunAngleTime(ishaAngle, 18 / 24, ccw: false);

    fajr = _fixHour(fajr + timezone - longitude / 15);
    sunrise = _fixHour(sunrise + timezone - longitude / 15);
    dhuhr = _fixHour(dhuhr + timezone - longitude / 15);
    asr = _fixHour(asr + timezone - longitude / 15);
    maghrib = _fixHour(maghrib + timezone - longitude / 15);
    isha = _fixHour(isha + timezone - longitude / 15);

    return PrayerDayTimes(
      fajr: _toDateTime(local, fajr),
      sunrise: _toDateTime(local, sunrise),
      dhuhr: _toDateTime(local, dhuhr),
      asr: _toDateTime(local, asr),
      maghrib: _toDateTime(local, maghrib),
      isha: _toDateTime(local, isha),
    );
  }

  DateTime _toDateTime(DateTime day, double hours) {
    final totalMinutes = (hours * 60).round();
    return DateTime(day.year, day.month, day.day).add(Duration(minutes: totalMinutes));
  }

  double _midDay(double julian) {
    return _fixHour(12 - _equationOfTime(julian));
  }

  double _sunDeclination(double julian) {
    return _sunPosition(julian).declination;
  }

  double _equationOfTime(double julian) {
    return _sunPosition(julian).equation;
  }

  _SunPosition _sunPosition(double julian) {
    final d = julian - 2451545.0;
    final g = _fixAngle(357.529 + 0.98560028 * d);
    final q = _fixAngle(280.459 + 0.98564736 * d);
    final l = _fixAngle(q + 1.915 * _sin(g) + 0.020 * _sin(2 * g));
    final e = 23.439 - 0.00000036 * d;
    final ra = _fixHour(_arctan2(_cos(e) * _sin(l), _cos(l)) / 15);
    return _SunPosition(
      declination: _arcsin(_sin(e) * _sin(l)),
      equation: q / 15 - ra,
    );
  }

  double _julianDate(int year, int month, int day) {
    var y = year;
    var m = month;
    if (m <= 2) {
      y -= 1;
      m += 12;
    }
    final a = (y / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (y + 4716)).floor() +
        (30.6001 * (m + 1)).floor() +
        day +
        b -
        1524.5;
  }

  double _fixAngle(double angle) => _fix(angle, 360);
  double _fixHour(double hour) => _fix(hour, 24);

  double _fix(double value, double base) {
    var result = value - base * (value / base).floor();
    return result < 0 ? result + base : result;
  }

  double _sin(double degree) => math.sin(_rad(degree));
  double _cos(double degree) => math.cos(_rad(degree));
  double _tan(double degree) => math.tan(_rad(degree));
  double _arcsin(double value) => _deg(math.asin(value));
  double _arccos(double value) => _deg(math.acos(value.clamp(-1.0, 1.0)));
  double _arctan2(double y, double x) => _deg(math.atan2(y, x));
  double _arccot(double value) => _deg(math.atan(1 / value));
  double _rad(double degree) => degree * math.pi / 180;
  double _deg(double radian) => radian * 180 / math.pi;
}

class _SunPosition {
  const _SunPosition({required this.declination, required this.equation});

  final double declination;
  final double equation;
}
