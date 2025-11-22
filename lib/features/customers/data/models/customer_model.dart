import '../../domain/entities/customer_entity.dart';

class CustomerModel extends CustomerEntity {
  CustomerModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.balance,
    super.imageUrl,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['CustomerID']?.toString() ?? '',
      name: json['CustomerName']?.toString() ?? 'Unknown',
      email: json['Email']?.toString() ?? 'No email',
      phone: json['Phone']?.toString() ?? 'No phone',
      balance: json['Balance']?.toString() ?? '0.0',
      imageUrl: json['ImagePath']?.toString(),
    );
  }
}