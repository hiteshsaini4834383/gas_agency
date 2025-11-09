import 'package:get/get.dart';

class PaymentRecord {
  final String productName;
  final double price;
  final int qty;
  final double paid;
  final String date;
  final String receiver;

  PaymentRecord({
    required this.productName,
    required this.price,
    required this.qty,
    required this.paid,
    required this.date,
    required this.receiver,
  });
}

class PaymentHistoryController extends GetxController {
  var payments = <PaymentRecord>[].obs;
  var totalPaid = 0.0.obs;
  var totalDue = 0.0.obs;
  var totalAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyData();
  }

  void loadDummyData() {
    // Example sequence like your logic
    payments.assignAll([
      PaymentRecord(
          productName: "Gas Refill",
          price: 900,
          qty: 1,
          paid: 500,
          date: "25 Oct 2025",
          receiver: "Rahul Sharma"),
      PaymentRecord(
          productName: "Water Bottle",
          price: 50,
          qty: 1,
          paid: 50,
          date: "28 Oct 2025",
          receiver: "Amit Verma"),
      PaymentRecord(
          productName: "Water Refill",
          price: 50,
          qty: 1,
          paid: 30,
          date: "01 Nov 2025",
          receiver: "Priya Singh"),
    ]);

    calculateTotals();
  }

  void calculateTotals() {
    double remaining = 0.0;
    double totalAmt = 0.0;
    double paidSum = 0.0;

    for (var p in payments) {
      totalAmt += p.price * p.qty;
      paidSum += p.paid;
      remaining += (p.price * p.qty) - p.paid;
    }

    totalPaid.value = paidSum;
    totalAmount.value = totalAmt;
    totalDue.value = remaining;
  }
}
