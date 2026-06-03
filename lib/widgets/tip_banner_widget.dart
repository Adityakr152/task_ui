import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class TipBannerWidget extends StatelessWidget {
  const TipBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.greenTip,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.greenBorder, width: 1),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: AppColors.green, size: 16),
          SizedBox(width: 8),
          Expanded(child: Text(AppStrings.tipMessage, style: TextStyle(fontSize: 12, color: AppColors.greenDark))),
          Icon(Icons.close, size: 16, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}