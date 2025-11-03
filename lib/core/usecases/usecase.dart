import 'package:dartz/dartz.dart';
import 'package:gym_app/core/error/failures.dart';

abstract class UseCase<Type, Param> {
  Future<Either<Failure, Type>> call([Param param]);
}

class NoParam {}
