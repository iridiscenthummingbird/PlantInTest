import 'package:flutter/material.dart';
import 'package:plantintest/presentation/modules/main/widgets/photo_card.dart';
import 'package:provider/provider.dart';

import '../controller.dart';
import 'no_photos.dart';

class PhotosGrid extends StatelessWidget {
  const PhotosGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MainController>();
    if (controller.photos.isEmpty && controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.photos.isEmpty) {
      return const NoPhotos();
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: GridView.builder(
        controller: controller.scrollController,
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1,
        ),
        itemCount: controller.photos.length + (controller.hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= controller.photos.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(),
              ),
            );
          }

          final photo = controller.photos[index];
          return PhotoCard(photo: photo);
        },
      ),
    );
  }
}
