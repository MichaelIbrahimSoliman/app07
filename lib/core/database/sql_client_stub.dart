
class SqlClient {
  Future<void> connect() async {
    throw UnsupportedError(
      'Direct SQL Server connections are not supported on Web.'
    );
  }

  Future<List<Map<String, dynamic>>> getCustomers() async {
    throw UnsupportedError(
      'Web cannot connect directly to SQL Server.'
    );
  }

  Future<void> addCustomer({
    required String name,
    required String email,
    String? phone,
  }) async {
    throw UnsupportedError(
      'Web cannot connect directly to SQL Server.'
    );
  }

  Future<void> close() async {}
}
