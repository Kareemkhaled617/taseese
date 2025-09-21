import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/system_entity.dart';
import '../entities/stage_entity.dart';
import '../entities/classroom_entity.dart';
import '../entities/term_entity.dart';
import '../entities/path_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<SystemEntity>>> getSystems();
  Future<Either<Failure, List<StageEntity>>> getStages(int systemId);
  Future<Either<Failure, List<ClassroomEntity>>> getClassrooms(int stageId);
  Future<Either<Failure, List<TermEntity>>> getTerms(int classroomId);
  Future<Either<Failure, List<PathEntity>>> getPaths(int classroomId);
}
