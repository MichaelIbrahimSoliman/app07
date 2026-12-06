
import 'package:flutter/material.dart';
import '../repositories/customer_repository.dart';
import '../models/customer.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() =>
      _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final repository = CustomerRepository();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  late Future<List<Customer>> customers;

  @override
  void initState() {
    super.initState();
    customers = repository.getAll();
  }

  void refresh() {
    setState(() {
      customers = repository.getAll();
    });
  }

  Future<void> addCustomer() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty) {
      return;
    }

    try {
      await repository.create(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
      );

      nameController.clear();
      emailController.clear();

      refresh();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SQL Server Customers'),
        actions: [
          IconButton(
            onPressed: refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Customer Name',
                  ),
                ),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: addCustomer,
                  child: const Text('Add Customer'),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Customer>>(
              future: customers,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('${snapshot.error}'),
                  );
                }

                final data = snapshot.data ?? [];

                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final customer = data[index];

                    return ListTile(
                      leading: CircleAvatar(
                        child: Text('${customer.id}'),
                      ),
                      title: Text(customer.name),
                      subtitle: Text(customer.email),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
