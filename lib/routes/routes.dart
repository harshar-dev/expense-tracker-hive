import 'package:expense_tracker/add_transaction/add_transaction_view.dart';
import 'package:expense_tracker/home/home_view.dart';
import 'package:get/get.dart';

dynamic routes()=>[
  GetPage(name: '/home', page: ()=>HomeView()),
  GetPage(name: '/add_transaction', page: ()=>AddTransactionView()),
];