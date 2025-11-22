import 'package:customer_management_app/core/constants/app_constants.dart';
import 'package:customer_management_app/core/errors/exceptions.dart';
import 'package:customer_management_app/core/network/api_service.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String userName, String password, String comId);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSourceImpl({required this.apiService});

  @override
  Future<UserModel> login(String userName, String password, String comId) async {
    final endpoint = '${AppConstants.loginEndpoint}?UserName=${Uri.encodeComponent(userName)}&Password=${Uri.encodeComponent(password)}&ComId=${Uri.encodeComponent(comId)}';
    final response = await apiService.get(endpoint);

    if (response is Map<String, dynamic> && response.containsKey('Token')) {
      return UserModel.fromJson(response);
    } else {
      throw ServerException('Invalid login response');
    }
  }
}