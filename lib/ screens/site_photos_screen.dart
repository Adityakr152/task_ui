
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../utils/dummy_data.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/project_card_widget.dart';
import '../widgets/visit_info_row_widget.dart';
import '../widgets/media_tabs_widget.dart';
import '../widgets/filter_tabs_widget.dart';
import '../widgets/tip_banner_widget.dart';
import '../widgets/photo_grid_widget.dart';
import '../widgets/capture_upload_row_widget.dart';
import '../widgets/additional_info_widget.dart';
import '../widgets/save_button_widget.dart';

class SitePhotosScreen extends StatefulWidget {
  const SitePhotosScreen({super.key});

  @override
  State<SitePhotosScreen> createState() => _SitePhotosScreenState();
}

class _SitePhotosScreenState extends State<SitePhotosScreen> {
  int _selectedMediaTab  = 0;
  int _selectedFilterTab = 0;

  static const List<IconData> _mediaIcons = [
    Icons.photo_outlined,
    Icons.videocam_outlined,
    Icons.threesixty,
    Icons.folder_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const SiteAppBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProjectCardWidget(project: DummyData.project),
                  const SizedBox(height: 12),
                  VisitInfoRowWidget(visit: DummyData.visit),
                  const SizedBox(height: 12),
                  MediaTabsWidget(
                    tabs: DummyData.mediaTabs,
                    icons: _mediaIcons,
                    selectedIndex: _selectedMediaTab,
                    onTabSelected: (i) => setState(() => _selectedMediaTab = i),
                  ),
                  const SizedBox(height: 10),
                  FilterTabsWidget(
                    tabs: DummyData.filterTabs,
                    selectedIndex: _selectedFilterTab,
                    onTabSelected: (i) => setState(() => _selectedFilterTab = i),
                  ),
                  const SizedBox(height: 10),
                  const TipBannerWidget(),
                  const SizedBox(height: 10),
                  PhotoGridWidget(photos: DummyData.photos),
                  const SizedBox(height: 12),
                  _buildLoadMoreButton(),
                  const SizedBox(height: 16),
                  const CaptureUploadRowWidget(),
                  const SizedBox(height: 16),
                  AdditionalInfoWidget(visit: DummyData.visit),
                  const SizedBox(height: 90),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SaveButtonWidget(onPressed: () {}),
    );
  }

  Widget _buildLoadMoreButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add, size: 16, color: AppColors.textSecondary),
          SizedBox(width: 6),
          Text(AppStrings.loadMorePhotos, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}