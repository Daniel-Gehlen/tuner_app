import 'package:dartz/dartz.dart';
import 'package:tuner_app/core/error/failures.dart';
import 'package:tuner_app/domain/entities/user.dart';
import 'package:tuner_app/domain/repositories/user_repository.dart';

class GetUsers {
  final UserRepository repository;
  
  GetUsers(this.repository);
  
  Future<Either<Failure, List<User>>> call() {
    return repository.getUsers();
  }
}
