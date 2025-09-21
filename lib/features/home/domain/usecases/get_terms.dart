import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/term_entity.dart';
import '../repositories/home_repository.dart';

class GetTerms {
  final HomeRepository repo;
  GetTerms(this.repo);
  Future<Either<Failure, List<TermEntity>>> call(int classroomId) =>
      repo.getTerms(classroomId);
}
