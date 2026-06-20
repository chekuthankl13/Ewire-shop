import 'package:dartz/dartz.dart';
import '../errors/failure.dart';

abstract class Usecase<T, P> {
  Future<Either<Failure, T>> call(P param);
}

abstract class StreamUsecase<T, P> {
  Stream<T> call(P param);
}

class NoParams {
  const NoParams();
}
