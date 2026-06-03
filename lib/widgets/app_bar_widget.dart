import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_text_styles.dart';

class SiteAppBar extends StatelessWidget {
  const SiteAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16, right: 16, bottom: 12,
      ),
      child: Row(
        children: [
          const Icon(Icons.arrow_back, color: AppColors.textPrimary, size: 24),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.appTitle, style: AppTextStyles.heading),
                Text(AppStrings.appSubtitle, style: AppTextStyles.subtitle),
              ],
            ),
          ),
          const Icon(Icons.camera_alt_outlined, color: AppColors.textPrimary, size: 24),
          const SizedBox(width: 16),
          Stack(
            children: [
              const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 26),
              Positioned(
                right: 0, top: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: AppColors.red, shape: BoxShape.circle),
                  child: const Text('12', style: TextStyle(color: AppColors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}