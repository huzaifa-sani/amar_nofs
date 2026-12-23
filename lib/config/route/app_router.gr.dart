// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i13;
import 'package:cubit_template/features/auth/screens/login_screen.dart' as _i6;
import 'package:cubit_template/features/auth/screens/reset_password_screen.dart'
    as _i10;
import 'package:cubit_template/features/auth/screens/signup_screen.dart'
    as _i11;
import 'package:cubit_template/features/home/home_screen.dart' as _i4;
import 'package:cubit_template/features/info/cubit/info_state.dart' as _i15;
import 'package:cubit_template/features/info/screens/info_screen.dart' as _i5;
import 'package:cubit_template/features/shell/screens/main_shell_screen.dart'
    as _i7;
import 'package:cubit_template/features/splash/screens/splash_screen.dart'
    as _i12;
import 'package:cubit_template/features/tools/screens/asma_screen.dart' as _i1;
import 'package:cubit_template/features/tools/screens/calendar_screen.dart'
    as _i2;
import 'package:cubit_template/features/tools/screens/dua_screen.dart' as _i3;
import 'package:cubit_template/features/tools/screens/qibla_screen.dart' as _i8;
import 'package:cubit_template/features/tools/screens/quran_screen.dart' as _i9;
import 'package:material_ui/material_ui.dart' as _i14;

/// generated route for
/// [_i1.AsmaScreen]
class AsmaRoute extends _i13.PageRouteInfo<void> {
  const AsmaRoute({List<_i13.PageRouteInfo>? children})
    : super(AsmaRoute.name, initialChildren: children);

  static const String name = 'AsmaRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i1.AsmaScreen();
    },
  );
}

/// generated route for
/// [_i2.CalendarScreen]
class CalendarRoute extends _i13.PageRouteInfo<void> {
  const CalendarRoute({List<_i13.PageRouteInfo>? children})
    : super(CalendarRoute.name, initialChildren: children);

  static const String name = 'CalendarRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i2.CalendarScreen();
    },
  );
}

/// generated route for
/// [_i3.DuaScreen]
class DuaRoute extends _i13.PageRouteInfo<void> {
  const DuaRoute({List<_i13.PageRouteInfo>? children})
    : super(DuaRoute.name, initialChildren: children);

  static const String name = 'DuaRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i3.DuaScreen();
    },
  );
}

/// generated route for
/// [_i4.HomeScreen]
class HomeRoute extends _i13.PageRouteInfo<void> {
  const HomeRoute({List<_i13.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomeScreen();
    },
  );
}

/// generated route for
/// [_i5.InfoScreen]
class InfoRoute extends _i13.PageRouteInfo<InfoRouteArgs> {
  InfoRoute({
    _i14.Key? key,
    required _i15.InfoType type,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         InfoRoute.name,
         args: InfoRouteArgs(key: key, type: type),
         initialChildren: children,
       );

  static const String name = 'InfoRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InfoRouteArgs>();
      return _i5.InfoScreen(key: args.key, type: args.type);
    },
  );
}

class InfoRouteArgs {
  const InfoRouteArgs({this.key, required this.type});

  final _i14.Key? key;

  final _i15.InfoType type;

  @override
  String toString() {
    return 'InfoRouteArgs{key: $key, type: $type}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InfoRouteArgs) return false;
    return key == other.key && type == other.type;
  }

  @override
  int get hashCode => key.hashCode ^ type.hashCode;
}

/// generated route for
/// [_i6.LoginScreen]
class LoginRoute extends _i13.PageRouteInfo<void> {
  const LoginRoute({List<_i13.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i6.LoginScreen();
    },
  );
}

/// generated route for
/// [_i7.MainShellScreen]
class MainShellRoute extends _i13.PageRouteInfo<void> {
  const MainShellRoute({List<_i13.PageRouteInfo>? children})
    : super(MainShellRoute.name, initialChildren: children);

  static const String name = 'MainShellRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i7.MainShellScreen();
    },
  );
}

/// generated route for
/// [_i8.QiblaScreen]
class QiblaRoute extends _i13.PageRouteInfo<void> {
  const QiblaRoute({List<_i13.PageRouteInfo>? children})
    : super(QiblaRoute.name, initialChildren: children);

  static const String name = 'QiblaRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i8.QiblaScreen();
    },
  );
}

/// generated route for
/// [_i9.QuranScreen]
class QuranRoute extends _i13.PageRouteInfo<void> {
  const QuranRoute({List<_i13.PageRouteInfo>? children})
    : super(QuranRoute.name, initialChildren: children);

  static const String name = 'QuranRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i9.QuranScreen();
    },
  );
}

/// generated route for
/// [_i10.ResetPasswordScreen]
class ResetPasswordRoute extends _i13.PageRouteInfo<void> {
  const ResetPasswordRoute({List<_i13.PageRouteInfo>? children})
    : super(ResetPasswordRoute.name, initialChildren: children);

  static const String name = 'ResetPasswordRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i10.ResetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i11.SignUpScreen]
class SignUpRoute extends _i13.PageRouteInfo<void> {
  const SignUpRoute({List<_i13.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i11.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i12.SplashScreen]
class SplashRoute extends _i13.PageRouteInfo<void> {
  const SplashRoute({List<_i13.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i12.SplashScreen();
    },
  );
}
