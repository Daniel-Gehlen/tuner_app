import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:tuner_app/data/services/connectivity_service.dart';
import 'package:tuner_app/data/datasources/user_remote_datasource.dart';
import 'package:tuner_app/data/repositories/user_repository_impl.dart';
import 'package:tuner_app/domain/repositories/user_repository.dart';
import 'package:tuner_app/domain/usecases/get_users.dart';
import 'package:tuner_app/presentation/controllers/user_controller.dart';

class AppBindings implements Bindings {
  @override
  void dependencies() {
    // External
    Get.lazyPut(() => Dio());
    Get.lazyPut(() => Connectivity());
    
    // Services
    Get.lazyPut<ConnectivityService>(() => ConnectivityServiceImpl(Get.find()));
    
    // Data sources
    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(dio: Get.find()),
    );
    
    // Repositories
    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(
        remoteDataSource: Get.find(),
        connectivity: Get.find(),
      ),
    );
    
    // Use cases
    Get.lazyPut(() => GetUsers(Get.find()));
    
    // Controllers
    Get.lazyPut(() => UserController(getUsers: Get.find()));
  }
}
