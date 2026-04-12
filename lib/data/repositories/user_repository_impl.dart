import 'package:dartz/dartz.dart';
import 'package:tuner_app/core/error/failures.dart';
import 'package:tuner_app/data/services/connectivity_service.dart';
import 'package:tuner_app/data/datasources/user_remote_datasource.dart';
import 'package:tuner_app/domain/entities/user.dart';
import 'package:tuner_app/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final ConnectivityService connectivity;
  
  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.connectivity,
  });
  
  @override
  Future<Either<Failure, List<User>>> getUsers() async {
    if (await connectivity.isConnected) {
      try {
        final users = await remoteDataSource.getUsers();
        return Right(users);
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } else {
      return Left(NetworkFailure());
    }
  }
}
