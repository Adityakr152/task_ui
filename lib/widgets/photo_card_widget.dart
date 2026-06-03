import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/photo_model.dart';

class PhotoCardWidget extends StatelessWidget {
  final PhotoModel photo;
  const PhotoCardWidget({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: photo.placeholderColor, borderRadius: BorderRadius.circular(10)),
              ),
              Positioned(
                top: 6, left: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.55), borderRadius: BorderRadius.circular(4)),
                  child: Text(photo.label, style: const TextStyle(fontSize: 8, color: AppColors.white, fontWeight: FontWeight.w600)),
                ),
              ),
              Positioned(
                top: 4, right: 4,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.more_vert, size: 14, color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(photo.time, style: const TextStyle(fontSize: 8, color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
        Text(photo.title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
        Row(children: [
          const Icon(Icons.person_outline, size: 10, color: AppColors.textSecondary),
          const SizedBox(width: 2),
          Flexible(child: Text(photo.capturedBy, style: const TextStyle(fontSize: 9, color: AppColors.textSecondary), overflow: TextOverflow.ellipsis)),
        ]),
      ],
    );
  }
}