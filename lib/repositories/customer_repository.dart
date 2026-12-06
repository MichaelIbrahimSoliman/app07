
import '../core/database/sql_client.dart';
import '../models/customer.dart';

class CustomerRepository {
  final SqlClient database = SqlClient();

  Future<List<Customer>> getAll() async {
    final data = await database.getCustomers();

    return data.map(Customer.fromMap).toList();
  }

  Future<void> create({
    required String name,
    required String email,
    String? phone,
  }) async {
    await database.addCustomer(
      name: name,
      email: email,
      phone: phone,
    );
  }
}
