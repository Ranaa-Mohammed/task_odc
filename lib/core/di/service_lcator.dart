import 'package:get_it/get_it.dart';
import 'package:task_odc/core/network/api_service.dart';
import 'package:task_odc/core/network/dio_factory.dart';
import 'package:task_odc/features/auth/data/repos/auth_repo_impl.dart';
import 'package:task_odc/features/auth/data/repos/base_auth_repo.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:dio/dio.dart';


final getIt = GetIt.instance;

class ServiceLocator {
  void setUpService() {
    //################### Cubit ###################
    getIt.registerLazySingleton<AuthCubit>(() => AuthCubit());

    //################### UseCases ###################


        //################### UseCases ###################
       getIt.registerLazySingleton<ApiService>(() => ApiService(DioFactory.getDio()));
    
    //################### Repositories ###################
    getIt.registerLazySingleton<BaseAuthRepo>(
      () => AuthRepoImpl(),
    );
    //################### DataSources ###################
    
    //################### Services ###################
    
  }
}
