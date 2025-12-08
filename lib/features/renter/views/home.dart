import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie/features/renter/controllers/home_controller.dart';
import 'package:hommie/utils/app_colors.dart';
import 'package:hommie/features/renter/views/apartments_screen.dart';
import 'package:hommie/features/renter/views/chat_screen.dart';
import 'package:hommie/features/renter/views/custom_navbar.dart';
import 'package:hommie/features/renter/views/favorites_screen.dart';
import 'package:hommie/features/renter/views/filter_screen.dart';
import 'package:hommie/features/renter/views/profile_screen.dart';
import 'package:hommie/features/renter/views/search_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();
    final List<Widget> pages = [
      const ApartmentsScreen(),
      const SearchScreen(),
      const FavoritesScreen(),
      const ChatScreen(),
      const ProfileScreen(),   
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,

      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(), 
        children: pages,
      ),
      
      bottomNavigationBar: Obx(() => CustomNavBar(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeTabIndex,
      )),
    );
  }
}