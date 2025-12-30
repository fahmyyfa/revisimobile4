import 'package:get/get.dart';

// HOME
import '../modules/home/views/home_view.dart';

// AUTH
import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';

// PROFILE
import '../modules/profile/views/profile_view.dart';

// CART
import '../modules/cart/views/cart_view.dart';

class AppRoutes {
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const profile = '/profile';
  static const cart = '/cart';

  static final pages = [
    GetPage(name: login, page: () => LoginView()),
    GetPage(name: register, page: () => RegisterView()),
    GetPage(name: home, page: () => const HomeView()),
    GetPage(name: profile, page: () => const ProfileView()),
    GetPage(name: cart, page: () => const CartView()),
  ];
}
