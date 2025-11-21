// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:plantintest/core/router/router.dart' as _i371;
import 'package:plantintest/repositories/auth_repository.dart' as _i142;
import 'package:plantintest/repositories/photo_repository.dart' as _i320;
import 'package:plantintest/services/auth_service.dart' as _i183;
import 'package:plantintest/services/photo_service.dart' as _i470;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i320.PhotoRepository>(() => _i320.PhotoRepository());
    gh.factory<_i142.AuthRepository>(
        () => _i142.AuthRepository(gh<_i460.SharedPreferences>()));
    gh.singleton<_i470.PhotoService>(
        () => _i470.PhotoService(gh<_i320.PhotoRepository>()));
    gh.singleton<_i183.AuthService>(
        () => _i183.AuthService(gh<_i142.AuthRepository>()));
    gh.singleton<_i371.AppRouter>(
        () => _i371.AppRouter(gh<_i183.AuthService>()));
    return this;
  }
}
