import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/stage_entity.dart';
import '../repositories/home_repository.dart';

class GetStages {
  final HomeRepository repo;

  GetStages(this.repo);

  Future<Either<Failure, List<StageEntity>>> call(int systemId) =>
      repo.getStages(systemId);
}
