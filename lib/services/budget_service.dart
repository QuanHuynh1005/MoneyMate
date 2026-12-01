
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/budget_model.dart';

class BudgetService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _userId {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Vui lòng đăng nhập để sử dụng ngân sách.');
    }

    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> get _budgetCollection {
    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('budgets');
  }

  // Lấy danh sách ngân sách
  Stream<List<MoneyBudget>> getBudgets() {
    return _budgetCollection.snapshots().map((snapshot) {
      final budgets = snapshot.docs.map((doc) {
        return MoneyBudget.fromMap(doc.id, doc.data());
      }).toList();

      budgets.sort((a, b) {
        final monthCompare = b.month.compareTo(a.month);

        if (monthCompare != 0) {
          return monthCompare;
        }

        return a.category.compareTo(b.category);
      });

      return budgets;
    });
  }

  // Thêm ngân sách
  Future<void> addBudget(MoneyBudget budget) async {
    _validateBudget(budget);

    final existingBudget = await _budgetCollection
        .where('category', isEqualTo: budget.category)
        .where('month', isEqualTo: budget.month)
        .limit(1)
        .get();

    if (existingBudget.docs.isNotEmpty) {
      throw Exception(
        'Danh mục này đã có ngân sách trong tháng ${budget.month}.',
      );
    }

    await _budgetCollection.add(budget.toMap());
  }

  // Cập nhật ngân sách
  Future<void> updateBudget(MoneyBudget budget) async {
    _validateBudget(budget);

    if (budget.id.isEmpty) {
      throw Exception('ID ngân sách không hợp lệ.');
    }

    final existingBudget = await _budgetCollection
        .where('category', isEqualTo: budget.category)
        .where('month', isEqualTo: budget.month)
        .limit(1)
        .get();

    final duplicate = existingBudget.docs.any(
      (doc) => doc.id != budget.id,
    );

    if (duplicate) {
      throw Exception(
        'Danh mục này đã có ngân sách trong tháng ${budget.month}.',
      );
    }

    await _budgetCollection
        .doc(budget.id)
        .update(budget.toMap());
  }

  // Xóa ngân sách
  Future<void> deleteBudget(String budgetId) async {
    if (budgetId.isEmpty) {
      throw Exception('ID ngân sách không hợp lệ.');
    }

    await _budgetCollection.doc(budgetId).delete();
  }

  // Kiểm tra dữ liệu ngân sách
  void _validateBudget(MoneyBudget budget) {
    if (budget.category.trim().isEmpty) {
      throw Exception('Vui lòng chọn danh mục.');
    }

    if (budget.limitAmount <= 0) {
      throw Exception('Ngân sách phải lớn hơn 0.');
    }

    if (!RegExp(r'^\d{4}-\d{2}$').hasMatch(budget.month)) {
      throw Exception('Tháng ngân sách không hợp lệ.');
    }
  }
}
