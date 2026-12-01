
import 'package:cloud_firestore/cloud_firestore.dart';

class MoneyBudget {
  final String id;
  final String category;
  final double limitAmount;
  final String month;
  final DateTime? createdAt;

  const MoneyBudget({
    required this.id,
    required this.category,
    required this.limitAmount,
    required this.month,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'limitAmount': limitAmount,
      'month': month,
      'createdAt': createdAt == null
          ? FieldValue.serverTimestamp()
          : Timestamp.fromDate(createdAt!),
    };
  }

  factory MoneyBudget.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return MoneyBudget(
      id: id,
      category: map['category'] ?? 'Other',
      limitAmount:
          (map['limitAmount'] as num?)?.toDouble() ?? 0,
      month: map['month'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
