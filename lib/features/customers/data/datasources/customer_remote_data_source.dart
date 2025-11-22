import 'package:customer_management_app/core/constants/app_constants.dart';
import 'package:customer_management_app/core/errors/exceptions.dart';
import 'package:customer_management_app/core/network/api_service.dart';
import '../models/customer_model.dart';

abstract class CustomerRemoteDataSource {
  Future<List<CustomerModel>> getCustomers({
    String? searchQuery,
    int pageNo = 1,
    int pageSize = 20,
    String sortBy = 'Balance',
  });
}

class CustomerRemoteDataSourceImpl implements CustomerRemoteDataSource {
  final ApiService apiService;

  CustomerRemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<CustomerModel>> getCustomers({
    String? searchQuery,
    int pageNo = 1,
    int pageSize = 20,
    String sortBy = 'Balance',
  }) async {
    String endpoint = '${AppConstants.customerListEndpoint}?'
        'pageNo=$pageNo&'
        'pageSize=$pageSize&'
        'SortyBy=$sortBy';

    if (searchQuery != null && searchQuery.isNotEmpty) {
      endpoint += '&searchquery=$searchQuery';
    }

    final response = await apiService.get(endpoint);

    if (response is List) {
      return response.map((item) => CustomerModel.fromJson(item)).toList();
    } else if (response is Map<String, dynamic> && response.containsKey('Customers')) {
      final customers = response['Customers'] as List;
      return customers.map((item) => CustomerModel.fromJson(item)).toList();
    } else {
      throw ServerException('Invalid response format for customers');
    }
  }
}