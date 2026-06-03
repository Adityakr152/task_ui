import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class MediaTabsWidget extends StatelessWidget {
  final List<String> tabs;
  final List<IconData> icons;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const MediaTabsWidget({super.key, required this.tabs, required this.icons, required this.selectedIndex, required this.onTabSelected});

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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: selected ? AppColors.primary : AppColors.border),
              ),
              child: Row(children: [
                Icon(icons[i], size: 15, color: selected ? AppColors.white : Colors.grey),
                const SizedBox(width: 6),
                Text(tabs[i], style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: selected ? AppColors.white : AppColors.textPrimary)),
              ]),
            ),
          );
        }),
      ),
    );
  }
}