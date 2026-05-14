import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/cart_controller.dart';
import 'home_page.dart';
import '../profile/profile_page.dart';

const _red = Color(0xFFD32F2F);

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final RxInt _currentIndex = 0.obs;
  final AuthController _authController = Get.find<AuthController>();
  final CartController _cartController = Get.find<CartController>();

  final List<Widget> _pages = const [
    HomePage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _cartController.loadCart(_authController.username.value);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: _pages[_currentIndex.value],
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 12,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex.value,
              onTap: (index) => _currentIndex.value = index,
              selectedItemColor: _red,
              unselectedItemColor: const Color(0xFFBDBDBD),
              backgroundColor: Colors.white,
              elevation: 0,
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
              unselectedLabelStyle: const TextStyle(fontSize: 11),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline_rounded),
                  activeIcon: Icon(Icons.person_rounded),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ));
  }
}
