import 'package:flutter/material.dart';
import 'package:project/core/constant/app_colors.dart';
import 'package:get/get.dart';
import 'package:project/view/auth/login.dart';

import '../../controller/navigation_controller.dart';
import '../trips/trips_cards.dart';

class Home extends StatelessWidget {
  // final TripController = Get.find<TripsController>();
  Home({super.key});
  final List<Widget> screens = [TripsCards(), LoginScreen()];
  @override
  Widget build(BuildContext context) {
    final NavigationController controller = Get.put(NavigationController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.cardColor,
        title: Text(
          'Find you trip',
          style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.lightTextColor),
        ),
        toolbarHeight: 70,
      ),
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: screens,
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeIndex,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
          ],
        ),
      ),
    );
  }
}
