
class Customer {
  final int id;
  final String name;
  final String email;
  final String? phone;

  Customer({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
  });

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['Id'] as int,
      name: map['Name'] as String,
      email: map['Email'] as String,
      phone: map['Phone'] as String?,
    );
  }
}
