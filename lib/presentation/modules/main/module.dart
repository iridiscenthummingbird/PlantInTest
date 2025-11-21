import 'package:flutter/material.dart';
import 'package:plantintest/presentation/modules/main/controller.dart';
import 'package:plantintest/presentation/modules/main/widgets/photos_grid.dart';
import 'package:provider/provider.dart';

import '../../../widget/widget_controller_builder.dart';

class MainModule extends StatelessWidget {
  const MainModule({super.key});

  static Widget page() {
    return const MainModule();
  }

  @override
  Widget build(BuildContext context) {
    return WidgetControllerBuilder(
      create: (_) => MainController(),
      builder: (context, __) {
        final controller = context.watch<MainController>();

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () => controller.uploadPhoto(),
            child: const Icon(Icons.add_a_photo),
          ),
          appBar: AppBar(
            title: const Text('Photo Gallery'),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () => controller.logout(),
              ),
            ],
          ),
          body: const PhotosGrid(),
        );
      },
    );
  }
}
