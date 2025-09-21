import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/system_entity.dart';
import '../repositories/home_repository.dart';

class GetSystems {
  final HomeRepository repo;
  GetSystems(this.repo);
  Future<Either<Failure, List<SystemEntity>>> call() => repo.getSystems();
}
