import 'dart:convert';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures.dart';
import '../datasourses/auth_local_data_source.dart';
import '../datasourses/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity> login(String userName, String password, String comId) async {
    try {
      final userModel = await remoteDataSource.login(userName, password, comId);
      await localDataSource.cacheUserData(
        userModel.token,
        json.encode(userModel.toJson()),
      );
      return UserEntity(
        token: userModel.token,
        userName: userModel.userName,
        comId: userModel.comId,
      );
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<bool> isUserLoggedIn() async {
    try {
      final token = await localDataSource.getToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      throw CacheFailure(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await localDataSource.clearUserData();
    } catch (e) {
      throw CacheFailure(e.toString());
    }
  }
}