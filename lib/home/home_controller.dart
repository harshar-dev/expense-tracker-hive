import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../models/transaction_model.dart';

class HomeController extends GetxController {

  late Box<TransactionModel> transactionBox;

  RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  RxDouble income = 0.0.obs;
  RxDouble expense = 0.0.obs;
  RxDouble totalBalance = 0.0.obs;

  @override
  void onInit() {
    super.onInit();

    transactionBox = Hive.box<TransactionModel>("transactions");

    loadTransactions();
  }

  void loadTransactions() {

    transactions.value = transactionBox.values.toList();

    calculateTotals();
  }

  void calculateTotals() {

    income.value = 0;
    expense.value = 0;

    for (var transaction in transactions) {

      if (transaction.type == "income") {
        income.value += transaction.amount;
      } else {
        expense.value += transaction.amount;
      }

    }

    totalBalance.value = income.value - expense.value;
  }

  String greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning";
    } else if (hour < 17) {
      return "Good Afternoon";
    } else if (hour < 21) {
      return "Good Evening";
    }

    return "Good Night";
  }
}