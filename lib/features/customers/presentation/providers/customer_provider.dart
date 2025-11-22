import 'package:flutter/foundation.dart';
import '../../domain/entities/customer_entity.dart';
import '../../domain/repositories/customer_repository.dart';
import '../../../../core/errors/failures.dart';

class CustomerProvider with ChangeNotifier {
  final CustomerRepository customerRepository;

  CustomerProvider({required this.customerRepository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  Failure? _error;
  Failure? get error => _error;

  List<CustomerEntity> _customers = [];
  List<CustomerEntity> get customers => _customers;

  int _currentPage = 1;
  bool _hasMore = true;
  String _searchQuery = '';

  Future<void> loadCustomers({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _customers.clear();
    }

    if (!_hasMore && !refresh) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newCustomers = await customerRepository.getCustomers(
        searchQuery: _searchQuery.isEmpty ? null : _searchQuery,
        pageNo: _currentPage,
      );

      if (refresh) {
        _customers = newCustomers;
      } else {
        _customers.addAll(newCustomers);
      }

      _hasMore = newCustomers.isNotEmpty;
      _currentPage++;
      _error = null;
    } on Failure catch (failure) {
      _error = failure;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreCustomers() async {
    if (_isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      final newCustomers = await customerRepository.getCustomers(
        searchQuery: _searchQuery.isEmpty ? null : _searchQuery,
        pageNo: _currentPage,
      );

      _customers.addAll(newCustomers);
      _hasMore = newCustomers.isNotEmpty;
      _currentPage++;
      _error = null;
    } on Failure catch (failure) {
      _error = failure;
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> searchCustomers(String query) async {
    _searchQuery = query;
    await loadCustomers(refresh: true);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}