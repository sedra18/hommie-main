import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie/utils/app_colors.dart';
import 'package:hommie/features/renter/views/filter_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Search',
          style: TextStyle(color: AppColors.backgroundLight),
        ),
        backgroundColor: AppColors.primary,
        // leading: Icon(Icons.arrow_back, color: AppColors.backgroundLight),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search for property',
                hintStyle: TextStyle(color: AppColors.textSecondaryLight),
                prefixIcon: Icon(Icons.search, color: AppColors.primary),
                suffixIcon: IconButton(
                  iconSize: 38.8,
                  onPressed: () => Get.to(() => FilterScreen()),
                  icon: Icon(Icons.filter_alt, color: AppColors.primary),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                //border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
