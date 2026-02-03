import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/customer.dart';

class CustomerController extends GetxController {
  var customers = <Customer>[].obs;
  var filtered = <Customer>[].obs;

  // Filter states
  var searchText = ''.obs;
  var selectedCity = 'All'.obs;
  var showOnlyActive = false.obs;
  var sortBy = 'Name (A-Z)'.obs;

  @override
  void onInit() {
    super.onInit();
    loadMockData();
  }

  void loadMockData() {
    customers.value = [
      Customer(id: 1, name: "Vishal Sharma", mobile: "9876543210", city: "Delhi", isActive: true, address: "12, Panama Villa, Jaipur, Rajasthan", email: "vishal1212@gmail.com"),
      Customer(id: 2, name: "Amit Patel", mobile: "9123456789", city: "Mumbai", isActive: false, address: "1, Ashok Nagar, Udaipur, Rajasthan", email: "am12@gmail.com"),
      Customer(id: 3, name: "Rohit Verma", mobile: "9988776655", city: "Bhopal", isActive: true, address: "46, Shakti Nagar, Chandni Chowk, New Delhi", email: "rohittt567@gmail.com"),
      Customer(id: 4, name: "Ankit Gupta", mobile: "9001122334", city: "Jaipur", isActive: true, address: "Vaishali Nagar, Jaipur", email: "ankit@gmail.com"),
      Customer(id: 5, name: "Suresh Kumar", mobile: "9011223344", city: "Indore", isActive: false, address: "Vijay Nagar, Indore", email: "suresh@gmail.com"),
      Customer(id: 6, name: "Neha Singh", mobile: "9022334455", city: "Pune", isActive: true, address: "Kothrud, Pune", email: "neha@gmail.com"),
      Customer(id: 7, name: "Pooja Mehta", mobile: "9033445566", city: "Agra", isActive: false, address: "Sadar Bazaar, Agra", email: "pooja@gmail.com"),
      Customer(id: 8, name: "Ravi Desai", mobile: "9044556677", city: "Lucknow", isActive: true, address: "Gomti Nagar, Lucknow", email: "ravi@gmail.com"),
      Customer(id: 9, name: "Karan Malhotra", mobile: "9055667788", city: "Chandigarh", isActive: true, address: "Sector 22, Chandigarh", email: "karan@gmail.com"),
      Customer(id: 10, name: "Nikhil Joshi", mobile: "9066778899", city: "Noida", isActive: false, address: "Sector 62, Noida", email: "nikhil@gmail.com"),
      Customer(id: 11, name: "Simran Kaur", mobile: "9077889900", city: "Amritsar", isActive: true, address: "Golden Temple Road, Amritsar", email: "simran@gmail.com"),
      Customer(id: 12, name: "Rahul Reddy", mobile: "9088990011", city: "Gurgaon", isActive: false, address: "Cyber Hub, Gurgaon", email: "rahul@gmail.com"),
      Customer(id: 13, name: "Manish Tiwari", mobile: "9099001122", city: "Faridabad", isActive: true, address: "NIT Faridabad", email: "manish@gmail.com"),
      Customer(id: 14, name: "Deepak Mishra", mobile: "9100112233", city: "Patna", isActive: true, address: "Boring Road, Patna", email: "deepak@gmail.com"),
      Customer(id: 15, name: "Riya Choudhary", mobile: "9111223344", city: "Kota", isActive: false, address: "Talwandi, Kota", email: "riya@gmail.com"),
      Customer(id: 16, name: "Arjun Rathore", mobile: "9122334455", city: "Jodhpur", isActive: true, address: "Paota, Jodhpur", email: "arjun@gmail.com"),
      Customer(id: 17, name: "Kavya Sharma", mobile: "9133445566", city: "Udaipur", isActive: true, address: "Fateh Sagar, Udaipur", email: "kavya@gmail.com"),
      Customer(id: 18, name: "Harsh Agarwal", mobile: "9144556677", city: "Kanpur", isActive: false, address: "Kalyanpur, Kanpur", email: "harsh@gmail.com"),
      Customer(id: 19, name: "Mehul Shah", mobile: "9155667788", city: "Ahmedabad", isActive: true, address: "Navrangpura, Ahmedabad", email: "mehul@gmail.com"),
      Customer(id: 20, name: "Sneha Kapoor", mobile: "9166778899", city: "Surat", isActive: true, address: "Adajan, Surat", email: "sneha@gmail.com"),
      Customer(id: 21, name: "Vikas Singh", mobile: "9177889900", city: "Meerut", isActive: false, address: "Shastri Nagar, Meerut", email: "vikas@gmail.com"),
      Customer(id: 22, name: "Tina Sharma", mobile: "9188990011", city: "Dehradun", isActive: true, address: "Rajpur Road, Dehradun", email: "tina@gmail.com"),
      Customer(id: 23, name: "Ajay Kumar", mobile: "9199001122", city: "Gwalior", isActive: true, address: "Lashkar, Gwalior", email: "ajay@gmail.com"),
      Customer(id: 24, name: "Sunita Devi", mobile: "9200112233", city: "Alwar", isActive: false, address: "Moti Dungri, Alwar", email: "sunita@gmail.com"),
      Customer(id: 25, name: "Prakash Jain", mobile: "9211223344", city: "Ajmer", isActive: true, address: "Dargah Road, Ajmer", email: "prakash@gmail.com"),
    ];
    applyFilters();
  }

  /// Get unique cities
  List<String> get cities {
    final list = customers.map((e) => e.city).toSet().toList();
    list.sort();
    return ['All', ...list];
  }

  /// Sort options
  List<String> get sortOptions => [
    'Name (A-Z)',
    'Name (Z-A)',
    'City (A-Z)',
    'Status (Active first)',
    'Status (Inactive first)',
  ];

  /// Apply all filters and sorting
  void applyFilters() {
    var result = customers.where((c) {
      final matchesSearch = searchText.value.isEmpty ||
          c.name.toLowerCase().contains(searchText.value.toLowerCase()) ||
          c.mobile.contains(searchText.value) ||
          c.email.toLowerCase().contains(searchText.value.toLowerCase());

      final matchesCity = selectedCity.value == 'All' || c.city == selectedCity.value;

      final matchesStatus = !showOnlyActive.value || c.isActive;

      return matchesSearch && matchesCity && matchesStatus;
    }).toList();

    // Apply sorting
    switch (sortBy.value) {
      case 'Name (Z-A)':
        result.sort((a, b) => b.name.compareTo(a.name));
        break;
      case 'City (A-Z)':
        result.sort((a, b) => a.city.compareTo(b.city));
        break;
      case 'Status (Active first)':
        result.sort((a, b) => b.isActive ? 1 : -1);
        break;
      case 'Status (Inactive first)':
        result.sort((a, b) => a.isActive ? 1 : -1);
        break;
      default: // 'Name (A-Z)'
        result.sort((a, b) => a.name.compareTo(b.name));
    }

    filtered.assignAll(result);
  }

  /// Search
  void search(String value) {
    searchText.value = value;
    applyFilters();
  }

  /// City filter
  void filterByCity(String city) {
    selectedCity.value = city;
    applyFilters();
  }

  /// Active filter
  void toggleActiveFilter(bool value) {
    showOnlyActive.value = value;
    applyFilters();
  }

  /// Sort by
  void sortByOption(String option) {
    sortBy.value = option;
    applyFilters();
  }

  /// Clear all filters
  void clearFilters() {
    searchText.value = '';
    selectedCity.value = 'All';
    showOnlyActive.value = false;
    sortBy.value = 'Name (A-Z)';
    applyFilters();
  }

  /// Get stats
  Map<String, int> get stats {
    final activeCount = customers.where((c) => c.isActive).length;
    final inactiveCount = customers.length - activeCount;
    return {
      'total': customers.length,
      'active': activeCount,
      'inactive': inactiveCount,
      'filtered': filtered.length,
    };
  }

  /// Toggle customer status globally
  void toggleStatus(int id) {
    final index = customers.indexWhere((c) => c.id == id);
    if (index != -1) {
      customers[index].isActive = !customers[index].isActive;
      customers.refresh();
      applyFilters();
    }
  }

  /// Update customer
  void updateCustomer(Customer updatedCustomer) {
    final index = customers.indexWhere((c) => c.id == updatedCustomer.id);
    if (index != -1) {
      customers[index] = updatedCustomer;
      customers.refresh();
      applyFilters();
    }
  }
}