
import 'package:flutter/material.dart';

import '../../models/transaction_model.dart';
import '../../services/transaction_service.dart';

const Color statisticsPink = Color(0xFFE88BAA);
const Color statisticsBackground = Color(0xFFFFF8FA);

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() =>
      _StatisticsScreenState();
}

class _StatisticsScreenState
    extends State<StatisticsScreen> {
  final TransactionService _transactionService =
      TransactionService();

  DateTime _selectedMonth = DateTime.now();

  String get _monthLabel =>
      'Tháng ${_selectedMonth.month}/${_selectedMonth.year}';

  bool _isSameMonth(DateTime date) {
    return date.year == _selectedMonth.year &&
        date.month == _selectedMonth.month;
  }

  void _changeMonth(int difference) {
    setState(() {
      _selectedMonth = DateTime(
        _selectedMonth.year,
        _selectedMonth.month + difference,
      );
    });
  }

  String _formatMoney(double amount) {
    final value = amount.round().toString();
    final buffer = StringBuffer();

    for (int i = 0; i < value.length; i++) {
      if (i > 0 && (value.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(value[i]);
    }

    return '${buffer.toString()}đ';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: statisticsBackground,
      appBar: AppBar(
        title: const Text(
          'Thống kê',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: statisticsBackground,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: StreamBuilder<List<MoneyTransaction>>(
        stream: _transactionService.getTransactions(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Không thể tải dữ liệu thống kê'),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(
                color: statisticsPink,
              ),
            );
          }

          final allTransactions = snapshot.data!;

          final transactions = allTransactions
              .where((transaction) =>
                  _isSameMonth(transaction.date))
              .toList();

          final income = transactions
              .where((transaction) => transaction.isIncome)
              .fold<double>(
                0,
                (sum, transaction) => sum + transaction.amount,
              );

          final expense = transactions
              .where((transaction) => !transaction.isIncome)
              .fold<double>(
                0,
                (sum, transaction) => sum + transaction.amount,
              );

          final balance = income - expense;

          final expenseByCategory =
              <String, double>{};

          for (final transaction in transactions) {
            if (!transaction.isIncome) {
              expenseByCategory[transaction.category] =
                  (expenseByCategory[transaction.category] ?? 0) +
                      transaction.amount;
            }
          }

          final sortedCategories =
              expenseByCategory.entries.toList()
                ..sort((a, b) =>
                    b.value.compareTo(a.value));

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildMonthSelector(),
              const SizedBox(height: 16),

              _buildSummaryCard(
                title: 'Tổng thu',
                amount: _formatMoney(income),
                icon: Icons.arrow_downward,
                color: Colors.green,
              ),
              const SizedBox(height: 12),

              _buildSummaryCard(
                title: 'Tổng chi',
                amount: _formatMoney(expense),
                icon: Icons.arrow_upward,
                color: Colors.redAccent,
              ),
              const SizedBox(height: 12),

              _buildSummaryCard(
                title: 'Thu chi ròng',
                amount: _formatMoney(balance),
                icon: Icons.account_balance_wallet,
                color: statisticsPink,
              ),
              const SizedBox(height: 24),

              const Text(
                'Chi tiêu theo danh mục',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              if (sortedCategories.isEmpty)
                _buildEmptyCategory()
              else
                ...sortedCategories.map((entry) {
                  final percentage = expense > 0
                      ? entry.value / expense
                      : 0.0;

                  return _buildCategoryItem(
                    category: entry.key,
                    amount: entry.value,
                    percentage: percentage,
                    totalExpense: expense,
                  );
                }),

              const SizedBox(height: 24),
              const Text(
                'Tổng quan thu chi',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              _buildIncomeExpenseChart(
                income: income,
                expense: expense,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => _changeMonth(-1),
            icon: const Icon(Icons.chevron_left),
          ),
          Text(
            _monthLabel,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: () => _changeMonth(1),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.black54,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCategory() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Text(
          'Chưa có khoản chi trong tháng này',
          style: TextStyle(color: Colors.black54),
        ),
      ),
    );
  }

  Widget _buildCategoryItem({
    required String category,
    required double amount,
    required double percentage,
    required double totalExpense,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  category,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                _formatMoney(amount),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage.clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: statisticsPink.withOpacity(0.12),
              color: statisticsPink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${(percentage * 100).toStringAsFixed(1)}% tổng chi tiêu',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomeExpenseChart({
    required double income,
    required double expense,
  }) {
    final maximum = income > expense ? income : expense;

    final incomeRatio =
        maximum > 0 ? income / maximum : 0.0;

    final expenseRatio =
        maximum > 0 ? expense / maximum : 0.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildChartBar(
            label: 'Thu',
            amount: income,
            ratio: incomeRatio,
            color: Colors.green,
          ),
          const SizedBox(height: 20),
          _buildChartBar(
            label: 'Chi',
            amount: expense,
            ratio: expenseRatio,
            color: Colors.redAccent,
          ),
        ],
      ),
    );
  }

  Widget _buildChartBar({
    required String label,
    required double amount,
    required double ratio,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              _formatMoney(amount),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 12,
            backgroundColor: color.withOpacity(0.12),
            color: color,
          ),
        ),
      ],
    );
  }
}
