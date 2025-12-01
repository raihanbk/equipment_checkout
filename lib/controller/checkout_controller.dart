// lib/controllers/checkout_controller.dart
import 'package:flutter/material.dart';
import '../models/equipment_checkout.dart';

class CheckoutController extends ChangeNotifier {
  List<EquipmentCheckout> _checkouts = [
    EquipmentCheckout(
      id: "1",
      itemName: "Canon EF 70-200mm f/2.8L",
      requestedBy: "Arjun",
      checkoutDate: DateTime(2025, 11, 28),
      returnDate: DateTime(2025, 11, 30), // Overdue
      status: "Checked Out",
    ),
    EquipmentCheckout(
      id: "2",
      itemName: "Sony A7S III Body",
      requestedBy: "Priya",
      checkoutDate: DateTime(2025, 11, 29),
      returnDate: DateTime(2025, 12, 5),
      status: "Checked Out",
    ),
    EquipmentCheckout(
      id: "3",
      itemName: "DJI Ronin-S Gimbal",
      requestedBy: "Rahul",
      checkoutDate: DateTime(2025, 11, 25),
      returnDate: DateTime(2025, 11, 27), // Overdue
      status: "Checked Out",
    ),
  ];

  List<EquipmentCheckout> get checkouts => _checkouts;

  void approveCheckout(String id) {
    _checkouts = _checkouts.map((item) {
      if (item.id == id) {
        return item.copyWith(status: "Checked Out");
      }
      return item;
    }).toList();
    notifyListeners();
  }

  void markReturned(String id) {
    _checkouts = _checkouts.map((item) {
      if (item.id == id) {
        return item.copyWith(status: "Returned");
      }
      return item;
    }).toList();
    notifyListeners();
  }
}