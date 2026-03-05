import 'package:get_it/get_it.dart';
import 'package:gadget_manager/core/config/app_config.dart';
import 'package:gadget_manager/core/network/api_client.dart';
import 'package:gadget_manager/core/network/dio_interceptor.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';
import 'package:gadget_manager/data/repositories/object_repository_impl.dart';
import 'package:gadget_manager/data/datasources/object_remote_datasource.dart';
import 'package:gadget_manager/domain/usecases/get_all_objects.dart';
import 'package:gadget_manager/domain/usecases/get_object.dart';
import 'package:gadget_manager/domain/usecases/create_object.dart';
import 'package:gadget_manager/domain/usecases/update_object.dart';
import 'package:gadget_manager/domain/usecases/patch_object.dart';
import 'package:gadget_manager/domain/usecases/delete_object.dart';
import 'package:gadget_manager/presentation/bloc/object_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton(() => AppConfig());
  sl.registerLazySingleton(() => DioInterceptor());
  sl.registerLazySingleton(() => ApiClient(config: sl(), interceptor: sl()));

  sl.registerLazySingleton<ObjectRemoteDataSource>(
    () => ObjectRemoteDataSourceImpl(apiClient: sl()),
  );

  sl.registerLazySingleton<ObjectRepository>(
    () => ObjectRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetAllObjects(sl()));
  sl.registerLazySingleton(() => GetObject(sl()));
  sl.registerLazySingleton(() => CreateObject(sl()));
  sl.registerLazySingleton(() => UpdateObject(sl()));
  sl.registerLazySingleton(() => PatchObject(sl()));
  sl.registerLazySingleton(() => DeleteObject(sl()));

  sl.registerLazySingleton(() => ObjectBloc(
    getAllObjects: sl(),
    getObject: sl(),
    createObject: sl(),
    updateObject: sl(),
    patchObject: sl(),
    deleteObject: sl(),
  ));
}
