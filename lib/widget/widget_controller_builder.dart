import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class WidgetControllerBuilder<T extends ChangeNotifier>
    extends StatelessWidget {
  final T? controller;
  final T? Function(BuildContext context)? create;
  final Widget Function(BuildContext context, T controller) builder;

  const WidgetControllerBuilder({
    super.key,
    required this.create,
    this.controller,
    required this.builder,
  }) : assert(controller == null);

  const WidgetControllerBuilder.value({
    super.key,
    required this.controller,
    required this.builder,
    this.create,
  }) : assert(create == null);

  @override
  Widget build(BuildContext context) {
    final valueBuilder = Builder(
      builder: (context) => builder(context, context.read<T>()),
    );

    if (controller != null) {
      return ChangeNotifierProvider.value(
        value: controller,
        child: valueBuilder,
      );
    }

    return ChangeNotifierProvider(create: create!, child: valueBuilder);
  }
}
