
import 'dart:convert';
import 'package:mssql_connection/mssql_connection.dart';

////_connection to database My SQL Mangement stuido
class SqlClient {
  final MssqlConnection _connection =
      MssqlConnection.getInstance();

  bool _connected = false;

  Future<void> connect() async {
    if (_connected) return;

    final result = await _connection.connect(
      ip: '192.168.56.1', // Replace with your PC IPv4
      port: '1433',
      databaseName: 'FlutterCRM',
      username: 'flutter_app',
      password: '*****',
      timeoutInSeconds: 15,
      encrypt: true,
      trustServerCertificate: true,
      tdsVersion: '7.4',
    );

    if (!result) {
      throw Exception('SQL Server connection failed');
    }

    _connected = true;
  }

  Future<List<Map<String, dynamic>>> getCustomers() async {
    await connect();

    final result = await _connection.getData(
      'SELECT Id, Name, Email, Phone '
      'FROM dbo.Customers ORDER BY Id DESC'
    );

    final decoded = jsonDecode(result);
    final rows = decoded['rows'] as List<dynamic>;

    return rows.map(
      (row) => Map<String, dynamic>.from(row),
    ).toList();
  }

  Future<void> close() async {
    if (_connected) {
      await _connection.disconnect();
      _connected = false;
    }
  }
}
