import 'package:get/get.dart';
import 'package:gamehub/pages/home/home_page.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}
