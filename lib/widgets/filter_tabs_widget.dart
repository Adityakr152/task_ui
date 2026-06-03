import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class FilterTabsWidget extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const FilterTabsWidget({super.key, required this.tabs, required this.selectedIndex, required this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final selected = selectedIndex == i;
          return GestureDetector(
            onTap: () => onTabSelected(i),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: selected ? AppColors.primary : AppColors.border),
              ),
              child: Text(tabs[i], style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: selected ? AppColors.white : AppColors.textPrimary)),
            ),
          );
        }),
      ),
    );
  }
}