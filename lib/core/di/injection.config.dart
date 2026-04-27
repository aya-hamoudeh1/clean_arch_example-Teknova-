// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:clean_arch_example/core/di/register_module.dart' as _i80;
import 'package:clean_arch_example/features/user/data/datasources/user_remote_data_source.dart'
    as _i500;
import 'package:clean_arch_example/features/user/data/repositories/user_repository_impl.dart'
    as _i237;
import 'package:clean_arch_example/features/user/domain/repositories/user_repository.dart'
    as _i400;
import 'package:clean_arch_example/features/user/domain/usecases/get_user_usecase.dart'
    as _i62;
import 'package:clean_arch_example/features/user/presentation/cubit/user_cubit.dart'
    as _i205;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i500.UserRemoteDataSource>(
      () => _i500.UserRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i400.UserRepository>(
      () => _i237.UserRepositoryImpl(gh<_i500.UserRemoteDataSource>()),
    );
    gh.lazySingleton<_i62.GetUserUseCase>(
      () => _i62.GetUserUseCase(gh<_i400.UserRepository>()),
    );
    gh.factory<_i205.UserCubit>(
      () => _i205.UserCubit(gh<_i62.GetUserUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i80.RegisterModule {}
