import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'injector.config.dart';

final injector = GetIt.instance;

@InjectableInit()
Future<void> initInjector() async {
  final prefs = await SharedPreferences.getInstance();
  injector.registerSingleton<SharedPreferences>(prefs);
  await injector.init();
}
