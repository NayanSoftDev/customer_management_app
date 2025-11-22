class CustomerEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String balance;
  final String? imageUrl;

  CustomerEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.balance,
    this.imageUrl,
  });
}