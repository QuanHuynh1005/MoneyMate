
import 'package:flutter/material.dart';

import '../../models/budget_model.dart';
import '../../models/category_model.dart';
import '../../models/transaction_model.dart';
import '../../services/budget_service.dart';
import '../../services/category_service.dart';
import '../../services/transaction_service.dart';
import '../../services/notification_service.dart';

const Color budgetPink = Color(0xFFE88BAA);
const Color budgetBackground = Color(0xFFFFF8FA);

class BudgetsScreen extends StatefulWidget {
  const BudgetsScreen({super.key});

  @override
  State<BudgetsScreen> createState() => _BudgetsScreenState();
}

class _BudgetsScreenState extends State<BudgetsScreen> {
  final BudgetService _budgetService = BudgetService();
  final CategoryService _categoryService = CategoryService();
  final TransactionService _transactionService = TransactionService();

  final NotificationService _notificationService =
    NotificationService();

  String _lastNotificationCheckSignature = '';

  late final Stream<List<MoneyBudget>> _budgetsStream;
  late final Stream<List<MoneyCategory>> _categoriesStream;
  late final Stream<List<MoneyTransaction>> _transactionsStream;

  @override
  void initState() {
    super.initState();

    _budgetsStream = _budgetService.getBudgets();
    _categoriesStream = _categoryService.getCategories();
    _transactionsStream = _transactionService.getTransactions();
  }

  String _currentMonth() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}';
  }

  double _getSpentAmount(
    MoneyBudget budget,
    List<MoneyTransaction> transactions,
  ) {
    double spent = 0;

    for (final transaction in transactions) {
      if (transaction.type != 'expense') continue;
      if (transaction.category != budget.category) continue;

      final transactionMonth =
          '${transaction.date.year}-'
          '${transaction.date.month.toString().padLeft(2, '0')}';

      if (transactionMonth == budget.month) {
        spent += transaction.amount;
      }
    }

    return spent;
  }

  Future<void> _checkBudgetNotifications(
  List<MoneyBudget> budgets,
  List<MoneyTransaction> transactions,
) async {
  final signature = budgets.map((budget) {
    final spent = _getSpentAmount(budget, transactions);

    return '${budget.id}_${budget.limitAmount}_$spent';
  }).join('|');

  // Chỉ kiểm tra lại khi dữ liệu ngân sách hoặc chi tiêu thay đổi.
  if (signature == _lastNotificationCheckSignature) return;

  _lastNotificationCheckSignature = signature;

  for (final budget in budgets) {
    if (budget.limitAmount <= 0) continue;

    final spent = _getSpentAmount(budget, transactions);
    final percentage = spent / budget.limitAmount;

    if (percentage >= 1) {
      await _notificationService.createNotificationIfNotExists(
        id: 'budget_${budget.id}_100',
        title: 'Ngân sách đã vượt giới hạn',
        message: 'Danh mục ${budget.category} đã sử dụng '
            '${(percentage * 100).round()}% ngân sách '
            '(${_formatMoney(spent)} / '
            '${_formatMoney(budget.limitAmount)}).',
        type: 'danger',
        budgetId: budget.id,
      );
    } else if (percentage >= 0.8) {
      await _notificationService.createNotificationIfNotExists(
        id: 'budget_${budget.id}_80',
        title: 'Cảnh báo ngân sách',
        message: 'Danh mục ${budget.category} đã sử dụng '
            '${(percentage * 100).round()}% ngân sách '
            '(${_formatMoney(spent)} / '
            '${_formatMoney(budget.limitAmount)}).',
        type: 'warning',
        budgetId: budget.id,
      );
    }
  }
}

  String _formatMoney(double amount) {
    final value = amount.round().toString();
    final result = StringBuffer();

    for (int i = 0; i < value.length; i++) {
      result.write(value[i]);

      final remaining = value.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        result.write('.');
      }
    }

    return '${result.toString()}đ';
  }

  String _formatMonth(String month) {
    final parts = month.split('-');

    if (parts.length != 2) return month;

    return 'Tháng ${parts[1]}/${parts[0]}';
  }

  Future<void> _showBudgetDialog({
    MoneyBudget? budget,
    required List<MoneyCategory> categories,
  }) async {
    final expenseCategories = categories
        .where((category) => category.type == 'expense')
        .toList();

    if (expenseCategories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'M cần tạo danh mục chi tiêu trước nhé.',
          ),
        ),
      );
      return;
    }

    final result = await showDialog<MoneyBudget>(
      context: context,
      builder: (_) => _BudgetFormDialog(
        categories: expenseCategories,
        budget: budget,
        currentMonth: _currentMonth(),
      ),
    );

    if (result == null) return;

    try {
      if (budget == null) {
        await _budgetService.addBudget(result);
      } else {
        await _budgetService.updateBudget(result);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            budget == null
                ? 'Đã thêm ngân sách'
                : 'Đã cập nhật ngân sách',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  Future<void> _deleteBudget(MoneyBudget budget) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa ngân sách'),
        content: Text(
          'M có chắc muốn xóa ngân sách ${budget.category} không?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Xóa',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await _budgetService.deleteBudget(budget.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã xóa ngân sách')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: budgetBackground,
      appBar: AppBar(
        title: const Text(
          'Ngân sách',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: budgetBackground,
        elevation: 0,
      ),
      body: StreamBuilder<List<MoneyCategory>>(
        stream: _categoriesStream,
        builder: (context, categorySnapshot) {
          if (categorySnapshot.hasError) {
            return const Center(
              child: Text('Không thể tải danh mục'),
            );
          }

          if (!categorySnapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(
                color: budgetPink,
              ),
            );
          }

          final categories = categorySnapshot.data!;

          return StreamBuilder<List<MoneyTransaction>>(
            stream: _transactionsStream,
            builder: (context, transactionSnapshot) {
              if (transactionSnapshot.hasError) {
                return const Center(
                  child: Text('Không thể tải giao dịch'),
                );
              }

              if (!transactionSnapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: budgetPink,
                  ),
                );
              }

              final transactions = transactionSnapshot.data!;

              return StreamBuilder<List<MoneyBudget>>(
                stream: _budgetsStream,
                builder: (context, budgetSnapshot) {
                  if (budgetSnapshot.hasError) {
                    return const Center(
                      child: Text('Không thể tải ngân sách'),
                    );
                  }

                  if (!budgetSnapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: budgetPink,
                      ),
                    );
                  }

                  final budgets = budgetSnapshot.data!;

                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;

                    _checkBudgetNotifications(budgets, transactions);
                  });

                  if (budgets.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.account_balance_wallet_outlined,
                              size: 64,
                              color: budgetPink,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Chưa có ngân sách nào',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Tạo ngân sách để theo dõi chi tiêu '
                              'hàng tháng của m nhé.',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () => _showBudgetDialog(
                                categories: categories,
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: budgetPink,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Tạo ngân sách'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      ...budgets.map((budget) {
                        final spent = _getSpentAmount(
                          budget,
                          transactions,
                        );

                        final remaining =
                            budget.limitAmount - spent;

                        final progress = budget.limitAmount > 0
                            ? (spent / budget.limitAmount)
                                .clamp(0.0, 1.0)
                            : 0.0;

                        final exceeded =
                            spent > budget.limitAmount;

                        return Card(
                          margin: const EdgeInsets.only(
                            bottom: 14,
                          ),
                          color: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        budget.category,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    PopupMenuButton<String>(
                                      onSelected: (value) {
                                        if (value == 'edit') {
                                          _showBudgetDialog(
                                            budget: budget,
                                            categories: categories,
                                          );
                                        } else if (value == 'delete') {
                                          _deleteBudget(budget);
                                        }
                                      },
                                      itemBuilder: (_) => const [
                                        PopupMenuItem(
                                          value: 'edit',
                                          child: Text('Chỉnh sửa'),
                                        ),
                                        PopupMenuItem(
                                          value: 'delete',
                                          child: Text('Xóa'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Text(
                                  _formatMonth(budget.month),
                                  style: const TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '${_formatMoney(spent)} / '
                                  '${_formatMoney(budget.limitAmount)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(10),
                                  child: LinearProgressIndicator(
                                    value: progress,
                                    minHeight: 10,
                                    backgroundColor:
                                        const Color(0xFFFFEAF0),
                                    valueColor:
                                        AlwaysStoppedAnimation<Color>(
                                      exceeded
                                          ? Colors.red
                                          : budgetPink,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  exceeded
                                      ? 'Đã vượt ${_formatMoney(-remaining)}'
                                      : 'Còn lại ${_formatMoney(remaining)}',
                                  style: TextStyle(
                                    color: exceeded
                                        ? Colors.red
                                        : Colors.green,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: StreamBuilder<List<MoneyCategory>>(
        stream: _categoriesStream,
        builder: (context, snapshot) {
          return FloatingActionButton(
            backgroundColor: budgetPink,
            foregroundColor: Colors.white,
            onPressed: snapshot.hasData
                ? () => _showBudgetDialog(
                      categories: snapshot.data!,
                    )
                : null,
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}

class _BudgetFormDialog extends StatefulWidget {
  final List<MoneyCategory> categories;
  final MoneyBudget? budget;
  final String currentMonth;

  const _BudgetFormDialog({
    required this.categories,
    required this.budget,
    required this.currentMonth,
  });

  @override
  State<_BudgetFormDialog> createState() =>
      _BudgetFormDialogState();
}

class _BudgetFormDialogState extends State<_BudgetFormDialog> {
  late final TextEditingController _amountController;
  late String _selectedCategory;
  late String _selectedMonth;

  @override
  void initState() {
    super.initState();

    _amountController = TextEditingController(
      text: widget.budget?.limitAmount.toStringAsFixed(0) ?? '',
    );

    _selectedCategory = widget.budget?.category ??
        widget.categories.first.name;

    _selectedMonth =
        widget.budget?.month ?? widget.currentMonth;
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _selectMonth() async {
    final parts = _selectedMonth.split('-');

    final initialDate = DateTime(
      int.tryParse(parts[0]) ?? DateTime.now().year,
      int.tryParse(parts[1]) ?? DateTime.now().month,
    );

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Chọn tháng ngân sách',
    );

    if (selectedDate == null) return;

    setState(() {
      _selectedMonth =
          '${selectedDate.year}-'
          '${selectedDate.month.toString().padLeft(2, '0')}';
    });
  }

  void _save() {
    final amountText = _amountController.text
        .trim()
        .replaceAll('.', '')
        .replaceAll(',', '');

    final amount = double.tryParse(amountText);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nhập ngân sách lớn hơn 0 nhé.'),
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      MoneyBudget(
        id: widget.budget?.id ?? '',
        category: _selectedCategory,
        limitAmount: amount,
        month: _selectedMonth,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.budget == null
            ? 'Tạo ngân sách'
            : 'Chỉnh sửa ngân sách',
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Danh mục chi tiêu',
              ),
              items: widget.categories.map((category) {
                return DropdownMenuItem(
                  value: category.name,
                  child: Text(category.name),
                );
              }).toList(),
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  _selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Giới hạn ngân sách',
                suffixText: 'đ',
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Tháng áp dụng'),
              subtitle: Text(_selectedMonth),
              trailing: const Icon(
                Icons.calendar_month,
                color: budgetPink,
              ),
              onTap: _selectMonth,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Hủy'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: budgetPink,
            foregroundColor: Colors.white,
          ),
          child: const Text('Lưu'),
        ),
      ],
    );
  }
}
