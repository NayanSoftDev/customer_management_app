import '../../domain/entities/customer_entity.dart';
import '../../domain/repositories/customer_repository.dart';
import '../datasources/customer_remote_data_source.dart';
import '../../../../core/errors/failures.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final CustomerRemoteDataSource remoteDataSource;

  CustomerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CustomerEntity>> getCustomers({
    String? searchQuery,
    int pageNo = 1,
    int pageSize = 20,
    String sortBy = 'Balance',
  }) async {
    try {
      final customers = await remoteDataSource.getCustomers(
        searchQuery: searchQuery,
        pageNo: pageNo,
        pageSize: pageSize,
        sortBy: sortBy,
      );
      return customers;
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}