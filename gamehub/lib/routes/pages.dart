part of 'routes.dart';

class Pages {
  Pages._();

  static const INITIAL = AppRoutes.HOME;

  static final routes = [
    GetPage(
        name: AppRoutes.HOME,
        page: () => const HomePage(),
        binding: HomeBinding()),
  ];
}
