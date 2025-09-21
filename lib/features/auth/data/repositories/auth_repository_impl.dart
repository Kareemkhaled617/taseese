import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/utils/constants/endpoints.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient client;

  AuthRepositoryImpl(this.client);

  @override
  Future<Either<Failure, User>> login(
    String emailOrPhone,
    String password,
  ) async {
    final response = await client.post(Endpoints.login, {
      "email_or_phone": emailOrPhone,
      "password": password,
      "type": "child",
      "noti_id": "786786",
    });

    if (response.success && response.data != null) {
      try {
        final token = response.data['data']['token'];
        final userData = response.data['data']['login_data'];

        final user = UserModel.fromJson({...userData, "token": token});

        return Right(user);
      } catch (_) {
        return Left(ServerFailure());
      }
    } else {
      return Left(ValidationFailure(response.message));
    }
  }
}
