import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String userName, String password, String comId);
  Future<bool> isUserLoggedIn();
  Future<void> logout();
}