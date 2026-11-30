import 'package:equatable/equatable.dart';
import 'package:tagdoc/core/error/result.dart';

abstract class BaseUsecase<T, Params> {
  Future<Result<T>> call(Params params);
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
