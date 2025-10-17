import 'package:gamehub/pages/home/home_binding.dart';
import 'package:gamehub/pages/home/home_page.dart';
import 'package:get/route_manager.dart';

part 'pages.dart';

abstract class AppRoutes {
  AppRoutes._();
  static const HOME = _Paths.HOME;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
}
