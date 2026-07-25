import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../home/home_controller.dart';

class AddTransactionView extends StatefulWidget {
  AddTransactionView({super.key});

  @override
  State<AddTransactionView> createState() => _AddTransactionViewState();
}

class _AddTransactionViewState extends State<AddTransactionView> {
  final category = ["Food", "Transport", "Shopping"];
  final amountcontroller = TextEditingController();
  final titlecontroller = TextEditingController();
  final datecontroller = TextEditingController();
  String? selectedCategory;
  String? transactionType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Transaction Page")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Amount",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              TextField(
                controller: amountcontroller,
                decoration: InputDecoration(
                  hintText: "Enter Amount",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 8),

              Text(
                "Title",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              TextField(
                controller: titlecontroller,
                decoration: InputDecoration(
                  hintText: "Enter Title",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Category",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              DropdownButtonFormField(
                decoration: InputDecoration(
                  hintText: "Select Category",
                  border: OutlineInputBorder(),
                ),
                items: category.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  selectedCategory = value;
                },
              ),

              SizedBox(height: 5),

              Text(
                "Transaction Type",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 5),

              Row(
                children: [
                  Radio(
                    value: "income",
                    groupValue: transactionType,
                    onChanged: (value) {
                      setState(() {
                        transactionType = value;
                      });
                    },
                  ),

                  Text("income"),

                  Radio(
                    value: "expense",
                    groupValue: transactionType,

                    onChanged: (value) {
                      setState(() {
                        transactionType = value;
                      });
                    },
                  ),

                  Text("expense"),
                ],
              ),
              SizedBox(height: 5),

              Text(
                "Date",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              TextField(
                controller: datecontroller,

                onTap: () async {
                  final selectedDate = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2006),
                    lastDate: DateTime(2200),
                  );
                  setState(() {
                    if (selectedDate != null) {
                      datecontroller.text = DateFormat(
                        'dd/MM/yyyy',
                      ).format(selectedDate);
                    }
                  });
                },
                readOnly: true,
                decoration: InputDecoration(
                  hintText: "Date",
                  border: OutlineInputBorder(),
                ),
              ),

              ElevatedButton(
               onPressed: () async {

  final transaction = TransactionModel(
    title: titlecontroller.text,
    amount: double.parse(amountcontroller.text),
    category: selectedCategory!,
    type: transactionType!,
    date: datecontroller.text,
  );

  final box = Hive.box<TransactionModel>("transactions");

  await box.add(transaction);

  Get.find<HomeController>().loadTransactions();

  Get.back();

},
                child: Text("Save Transaction"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
