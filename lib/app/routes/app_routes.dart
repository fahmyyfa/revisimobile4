import 'package:get/get.dart';
import '../modules/home/views/home_view.dart';

class AppRoutes {
  static const home = '/';

  static final pages = [GetPage(name: home, page: () => const HomeView())];
}
