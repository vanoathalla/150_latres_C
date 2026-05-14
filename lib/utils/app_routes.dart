import 'package:get/get.dart';
import '../views/auth/login_page.dart';
import '../views/home/main_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String main = '/main';

  static final List<GetPage> pages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: main, page: () => const MainPage()),
  ];
}
