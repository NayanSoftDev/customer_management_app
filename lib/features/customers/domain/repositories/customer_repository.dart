import '../entities/customer_entity.dart';

abstract class CustomerRepository {
  Future<List<CustomerEntity>> getCustomers({
    String? searchQuery,
    int pageNo = 1,
    int pageSize = 20,
    String sortBy = 'Balance',
  });
}