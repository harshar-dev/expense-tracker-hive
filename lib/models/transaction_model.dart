import 'package:hive/hive.dart';

part 'transaction_model.g.dart';

@HiveType(typeId: 0)
class TransactionModel {

  @HiveField(0)
  final String title;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final String type;

  @HiveField(4)
  final String date;


  TransactionModel({
    required this.title,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
  });

}