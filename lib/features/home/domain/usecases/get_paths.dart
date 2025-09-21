import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/path_entity.dart';
import '../repositories/home_repository.dart';

class GetPaths {
  final HomeRepository repo;
  GetPaths(this.repo);
  Future<Either<Failure, List<PathEntity>>> call(int classroomId) =>
      repo.getPaths(classroomId);
}
