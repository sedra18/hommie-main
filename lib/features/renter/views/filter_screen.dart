import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie/features/renter/controllers/filter_controller.dart';
import 'package:hommie/utils/app_colors.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FilterController());

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text(
          'Filters',
          style: TextStyle(color: AppColors.backgroundLight),
        ),
        backgroundColor: AppColors.primary,
        leading: IconButton(
          color: AppColors.backgroundLight,
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // City
              const Text('City', style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter city',
                ),
                onChanged: (value) => controller.city.value = value,
              ),
              const SizedBox(height: 16),

              // Governorate
              const Text(
                'Governorate',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter governorate',
                ),
                onChanged: (value) => controller.governorate.value = value,
              ),
              const SizedBox(height: 24),
              const Text(
                'Address',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Address',
                ),
                onChanged: (value) => controller.governorate.value = value,
              ),
              const SizedBox(height: 24),
              // Price
              const Text(
                'Price',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'enter min',
                      ),
                    ),
                 
                  ),
                  const SizedBox(width: 8),
                  const Text('-'),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'enter max',
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              Divider(),
              const SizedBox(height: 16),
              // Rooms
              const Text(
                'Rooms',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'enter min',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('-'),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'enter max',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Size
              const Text(
                'Size',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'enter min',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('-'),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'enter max',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: controller.clearFilters,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.backgroundLight,
                        foregroundColor: AppColors.textPrimaryLight,
                      ),
                      child: const Text(
                        'Clear',
                        style: TextStyle(color: AppColors.textPrimaryLight),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      onPressed: controller.applyFilters,
                      child: const Text(
                        'Apply',
                        style: TextStyle(color: AppColors.backgroundLight),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
