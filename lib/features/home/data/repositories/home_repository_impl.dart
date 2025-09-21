import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/utils/constants/endpoints.dart';
import '../../domain/entities/classroom_entity.dart';
import '../../domain/entities/path_entity.dart';
import '../../domain/entities/stage_entity.dart';
import '../../domain/entities/system_entity.dart';
import '../../domain/entities/term_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../models/classroom_model.dart';
import '../models/path_model.dart';
import '../models/stage_model.dart';
import '../models/system_model.dart';
import '../models/term_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final ApiClient client;

  HomeRepositoryImpl(this.client);

  @override
  Future<Either<Failure, List<SystemEntity>>> getSystems() async {
    final res = await client.post(Endpoints.systems, {});
    if (res.success && res.data != null) {
      try {
        final list = (res.data['data'] as List)
            .map((e) => SystemModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(ServerFailure());
      }
    }
    return Left(ValidationFailure(res.message));
  }

  @override
  Future<Either<Failure, List<StageEntity>>> getStages(int systemId) async {
    final res = await client.post(Endpoints.stages, {'system_id': systemId});
    if (res.success && res.data != null) {
      try {
        final list = (res.data['data'] as List)
            .map((e) => StageModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(ServerFailure());
      }
    }
    return Left(ValidationFailure(res.message));
  }

  @override
  Future<Either<Failure, List<ClassroomEntity>>> getClassrooms(
    int stageId,
  ) async {
    final res = await client.post(Endpoints.classrooms, {'stage_id': stageId});
    if (res.success && res.data != null) {
      try {
        final list = (res.data['data'] as List)
            .map((e) => ClassroomModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(ServerFailure());
      }
    }
    return Left(ValidationFailure(res.message));
  }

  @override
  Future<Either<Failure, List<TermEntity>>> getTerms(int classroomId) async {
    final res = await client.post(Endpoints.terms, {
      'classroom_id': classroomId,
    });
    if (res.success && res.data != null) {
      try {
        final list = (res.data['data'] as List)
            .map((e) => TermModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(ServerFailure());
      }
    }
    return Left(ValidationFailure(res.message));
  }

  @override
  Future<Either<Failure, List<PathEntity>>> getPaths(int classroomId) async {
    final res = await client.post(Endpoints.paths, {
      'classroom_id': classroomId,
    });
    if (res.success && res.data != null) {
      try {
        final list = (res.data['data'] as List)
            .map((e) => PathModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(ServerFailure());
      }
    }
    return Left(ValidationFailure(res.message));
  }
}
