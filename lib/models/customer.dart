import 'dart:ui';

import 'package:flutter/material.dart';

class Customer {
  int id;
  String name;
  String mobile;
  String city;
  bool isActive;
  String email;
  String address;

  Customer({
    required this.id,
    required this.name,
    required this.mobile,
    required this.city,
    required this.isActive,
    required this.address,
    required this.email,
  });

  // Helper method to get status color
  Color get statusColor => isActive ? Colors.green : Colors.red;

  // Helper method to get status text
  String get statusText => isActive ? 'Active' : 'Inactive';

  // Helper method to get initials for avatar
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.length >= 2 ? name.substring(0, 2).toUpperCase() : name.toUpperCase();
  }

  // Helper method to get random avatar color
  Color get avatarColor {
    final colors = [
      Colors.blue,
      Colors.purple,
      Colors.orange,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
      Colors.cyan,
      Colors.deepOrange,
    ];
    return colors[id % colors.length];
  }
}