import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/customer_controller.dart';
import '../models/customer.dart';

class CustomerDetailScreen extends StatelessWidget {
  final Customer customer;

  CustomerDetailScreen({Key? key, required this.customer}) : super(key: key);

  final CustomerController controller = Get.find<CustomerController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Details'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _showEditDialog(context),
            tooltip: 'Edit Customer',
          ),
        ],
      ),
      body: Obx(() {
        // Get latest customer data
        final currentCustomer = controller.customers.firstWhere(
              (c) => c.id == customer.id,
          orElse: () => customer,
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Profile Header
              _buildProfileHeader(currentCustomer),
              const SizedBox(height: 30),

              // Contact Information Card
              _buildInfoCard(currentCustomer),
              const SizedBox(height: 20),

              // Status Toggle Card
              _buildStatusCard(currentCustomer),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProfileHeader(Customer customer) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: customer.avatarColor.withOpacity(0.2),
            shape: BoxShape.circle,
            border: Border.all(
              color: customer.avatarColor,
              width: 3,
            ),
          ),
          child: Center(
            child: Text(
              customer.initials,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: customer.avatarColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          customer.name,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Customer ID: #${customer.id.toString().padLeft(4, '0')}',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(Customer customer) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            _buildInfoRow(Icons.phone, 'Mobile', customer.mobile),
            const Divider(height: 30),
            _buildInfoRow(Icons.email, 'Email', customer.email),
            const Divider(height: 30),
            _buildInfoRow(Icons.location_city, 'City', customer.city),
            const Divider(height: 30),
            _buildInfoRow(Icons.location_on, 'Address', customer.address),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue, size: 22),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusCard(Customer customer) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Account Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: customer.statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: customer.statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        customer.statusText,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: customer.statusColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text(
                'Toggle Account Status',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                customer.isActive
                    ? 'Customer can place orders'
                    : 'Customer account is suspended',
              ),
              value: customer.isActive,
              onChanged: (value) {
                controller.toggleStatus(customer.id);
                Get.snackbar(
                  'Status Updated',
                  '${customer.name} is now ${value ? "Active" : "Inactive"}',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: value ? Colors.green : Colors.red,
                  colorText: Colors.white,
                );
              },
              secondary: Icon(
                customer.isActive ? Icons.check_circle : Icons.remove_circle,
                color: customer.statusColor,
              ),
              tileColor: Colors.grey.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    final currentCustomer = controller.customers.firstWhere(
          (c) => c.id == customer.id,
      orElse: () => customer,
    );

    final nameController = TextEditingController(text: currentCustomer.name);
    final mobileController = TextEditingController(text: currentCustomer.mobile);
    final emailController = TextEditingController(text: currentCustomer.email);
    final addressController = TextEditingController(text: currentCustomer.address);
    final cityController = TextEditingController(text: currentCustomer.city);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Customer'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: mobileController,
                decoration: const InputDecoration(
                  labelText: 'Mobile',
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: cityController,
                decoration: const InputDecoration(
                  labelText: 'City',
                  prefixIcon: Icon(Icons.location_city),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: 'Address',
                  prefixIcon: Icon(Icons.home),
                ),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isEmpty ||
                  mobileController.text.isEmpty ||
                  emailController.text.isEmpty) {
                Get.snackbar(
                  'Validation Error',
                  'Please fill all required fields',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              final updatedCustomer = Customer(
                id: currentCustomer.id,
                name: nameController.text,
                mobile: mobileController.text,
                email: emailController.text,
                city: cityController.text,
                address: addressController.text,
                isActive: currentCustomer.isActive,
              );

              controller.updateCustomer(updatedCustomer);
              Get.back();
              Get.snackbar(
                'Success',
                'Customer updated successfully',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}