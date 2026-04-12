import 'package:dartz/dartz.dart';
import 'package:tuner_app/core/error/failures.dart';
import 'package:tuner_app/domain/entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, List<User>>> getUsers();
}
