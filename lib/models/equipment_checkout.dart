// lib/models/equipment_checkout.dart
class EquipmentCheckout {
  final String id;
  final String itemName;
  final String requestedBy;
  final DateTime checkoutDate;
  final DateTime returnDate;
  final String status; // "Pending", "Checked Out", "Returned", "Overdue"

  EquipmentCheckout({
    required this.id,
    required this.itemName,
    required this.requestedBy,
    required this.checkoutDate,
    required this.returnDate,
    this.status = "Pending",
  });

  // Check if overdue
  bool get isOverdue {
    if (status == "Returned") return false;
    return DateTime.now().isAfter(returnDate);
  }

  // Copy with updated status
  EquipmentCheckout copyWith({
    String? status,
    DateTime? returnDate,
  }) {
    return EquipmentCheckout(
      id: id,
      itemName: itemName,
      requestedBy: requestedBy,
      checkoutDate: checkoutDate,
      returnDate: returnDate ?? this.returnDate,
      status: status ?? this.status,
    );
  }
}