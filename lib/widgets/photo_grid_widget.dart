import 'package:flutter/material.dart';
import '../models/photo_model.dart';
import 'photo_card_widget.dart';

class PhotoGridWidget extends StatelessWidget {
  final List<PhotoModel> photos;
  const PhotoGridWidget({super.key, required this.photos});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.72,
        ),
        itemCount: photos.length,
        itemBuilder: (_, i) => PhotoCardWidget(photo: photos[i]),
      ),
    );
  }
}