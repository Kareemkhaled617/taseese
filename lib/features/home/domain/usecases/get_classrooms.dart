import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/classroom_entity.dart';
import '../repositories/home_repository.dart';

class GetClassrooms {
  final HomeRepository repo;
  GetClassrooms(this.repo);
  Future<Either<Failure, List<ClassroomEntity>>> call(int stageId) =>
      repo.getClassrooms(stageId);
}
