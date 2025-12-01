// lib/views/equipment_checkout_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../controller/checkout_controller.dart';
import '../models/equipment_checkout.dart';

class EquipmentCheckoutScreen extends StatelessWidget {
  const EquipmentCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CheckoutController(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Equipment Checkout"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Consumer<CheckoutController>(
          builder: (context, controller, child) {
            final checkouts = controller.checkouts;

            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: checkouts.length,
              itemBuilder: (context, index) {
                final item = checkouts[index];
                final bool isOverdue = item.isOverdue;

                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isOverdue
                        ? Colors.red.shade100 // RED FOR OVERDUE
                        : item.status == "Returned"
                        ? Colors.green.shade50
                        : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isOverdue
                          ? Colors.red.shade300
                          : Colors.grey.shade300,
                      width: isOverdue ? 2 : 1,
                    ),
                    boxShadow: isOverdue
                        ? [BoxShadow(color: Colors.red.withOpacity(0.3), blurRadius: 8)]
                        : null,
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: isOverdue ? Colors.red : Colors.deepPurple,
                      child: Icon(
                        item.status == "Returned" ? Icons.check : Icons.camera_alt,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      item.itemName,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Requested by: ${item.requestedBy}"),
                        Text("Return by: ${DateFormat('dd MMM yyyy').format(item.returnDate)}"),
                        if (isOverdue)
                          Text(
                            "OVERDUE!",
                            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                          ),
                      ],
                    ),
                    trailing: _buildActionButtons(context, controller, item),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, CheckoutController controller, EquipmentCheckout item) {
    if (item.status == "Returned") {
      return Icon(Icons.check_circle, color: Colors.green);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (item.status == "Pending")
          ElevatedButton(
            onPressed: () => controller.approveCheckout(item.id),
            child: Text("Approve"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          ),
        if (item.status == "Checked Out")
          ElevatedButton(
            onPressed: () => controller.markReturned(item.id),
            child: Text("Returned"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          ),
      ],
    );
  }
}