import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan1_11pplg1/controllers/navbar_controller.dart';


class NavbarPage extends StatelessWidget {
  NavbarPage({super.key});

  final NavbarController homeController = Get.put(NavbarController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        // 🔥 BODY
        body: IndexedStack(
          index: homeController.currentIndex.value,
          children: homeController.pages,
        ),

        // 🔥 BOTTOM NAVBAR
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: homeController.currentIndex.value,
          onTap: (index) {
            homeController.changePage(index);
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF6A4CAF),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.movie),
              label: 'Film',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.camera),
              label: 'Studio',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
