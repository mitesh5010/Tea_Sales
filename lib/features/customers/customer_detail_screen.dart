import 'package:flutter/material.dart';
import 'package:tea_sales/core/theme/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerDetailScreen extends StatefulWidget {
  final Map<String, dynamic> customer;

  const CustomerDetailScreen({super.key, required this.customer});

  @override
  State<CustomerDetailScreen> createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends State<CustomerDetailScreen> {
  late final List<Map<String, dynamic>> transactions =
      widget.customer['transactions'] as List<Map<String, dynamic>>;
  late final List<Map<String, dynamic>> cupSales =
      widget.customer['cupSales'] as List<Map<String, dynamic>>? ?? [];
  DateTime? _startDate;
  DateTime? _endDate;
  bool _showPaymentHistory = false;
  bool _showCupSalesHistory = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.customer['name'],
          style: TeaAppTheme.textTheme.labelLarge,
        ),
        backgroundColor: TeaAppTheme.leafGreen,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BalanceCard(widget.customer['balance']),
            _InfoCard(
              "Phone",
              widget.customer['phone'],
              Icons.perm_contact_cal_outlined,
              isPhone: true,
            ),
            _InfoCard("Address", widget.customer['address'], Icons.home),
            BalanceManagementSection(
              onAddPayment: () => _showAddPaymentDialog(context),
              onGenerateReport: () => _generateReport(context),
            ),
            _CollapsibleSection(
              title: "Payment History",
              isExpanded: _showPaymentHistory,
              onToggle:
                  () => setState(
                    () => _showPaymentHistory = !_showPaymentHistory,
                  ),
              child: TransactionHistoryList(transactions, _startDate, _endDate),
            ),
            _CollapsibleSection(
              title: "Sales History",
              isExpanded: _showCupSalesHistory,
              onToggle:
                  () => setState(
                    () => _showCupSalesHistory = !_showCupSalesHistory,
                  ),
              child: CupSalesHistoryList(cupSales, _startDate, _endDate),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddPaymentDialog(BuildContext context) {
    final amountController = TextEditingController();
    String selectedMode = 'Cash';
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: TeaAppTheme.defaultRadius,
            ),
            child: _PaymentDialogContent(
              amountController: amountController,
              selectedMode: selectedMode,
              selectedDate: selectedDate,
              onSave: () {
                if (amountController.text.isNotEmpty) {
                  _addPayment(
                    double.parse(amountController.text),
                    selectedDate,
                    selectedMode,
                  );
                  Navigator.of(context).pop();
                }
              },
              onDateChanged: (date) => selectedDate = date,
              onModeChanged: (mode) => selectedMode = mode,
            ),
          ),
    );
  }

  void _addPayment(double amount, DateTime date, String mode) {
    setState(() {
      widget.customer['balance'] = (widget.customer['balance'] ?? 0.0) + amount;
      transactions.insert(0, {
        'date': '${date.day}/${date.month}/${date.year}',
        'amount': amount,
        'paymentMode': mode,
        'type': 'Payment',
      });
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Payment of ₹$amount added successfully',
          style: TeaAppTheme.textTheme.bodyMedium,
        ),
        backgroundColor: TeaAppTheme.deepForestGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      ),
    );
  }

  void _generateReport(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(
              'Report Generated',
              style: TeaAppTheme.textTheme.titleLarge,
            ),
            content: Text(
              'Customer report for ${widget.customer['name']} has been generated successfully.',
              style: TeaAppTheme.textTheme.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK', style: TeaAppTheme.textTheme.bodyMedium),
              ),
            ],
          ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not launch phone dialer',
            style: TeaAppTheme.textTheme.bodyMedium,
          ),
          backgroundColor: TeaAppTheme.deepForestGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: TeaAppTheme.defaultRadius,
          ),
        ),
      );
    }
  }

  void _showDateRangePicker(BuildContext context) {
    DateTime startDate =
        _startDate ?? DateTime.now().subtract(const Duration(days: 30));
    DateTime endDate = _endDate ?? DateTime.now();

    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: TeaAppTheme.defaultRadius,
            ),
            child: _DateRangePickerContent(
              startDate: startDate,
              endDate: endDate,
              onApply: () {
                setState(() {
                  _startDate = startDate;
                  _endDate = endDate;
                });
                Navigator.of(context).pop();
              },
              onDateChanged: (start, end) {
                startDate = start;
                endDate = end;
              },
            ),
          ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isPhone;

  const _InfoCard(this.label, this.value, this.icon, {this.isPhone = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: ListTile(
        leading: Icon(icon, color: TeaAppTheme.leafGreen),
        title: Text(
          label,
          style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value, style: TeaAppTheme.textTheme.bodyMedium),
        onTap:
            isPhone
                ? () => _CustomerDetailScreenState()._makePhoneCall(value)
                : null,
        trailing:
            isPhone ? Icon(Icons.call, color: TeaAppTheme.leafGreen) : null,
      ),
    );
  }
}

class _CollapsibleSection extends StatelessWidget {
  final String title;
  final bool isExpanded;
  final VoidCallback onToggle;
  final Widget child;

  const _CollapsibleSection({
    required this.title,
    required this.isExpanded,
    required this.onToggle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: Text(title, style: TeaAppTheme.textTheme.headlineMedium),
            trailing: Icon(
              isExpanded ? Icons.expand_less : Icons.expand_more,
              color: TeaAppTheme.leafGreen,
            ),
            onTap: onToggle,
          ),
          if (isExpanded) child,
        ],
      ),
    );
  }
}

class _PaymentDialogContent extends StatefulWidget {
  final TextEditingController amountController;
  final String selectedMode;
  final DateTime selectedDate;
  final VoidCallback onSave;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<String> onModeChanged;

  const _PaymentDialogContent({
    required this.amountController,
    required this.selectedMode,
    required this.selectedDate,
    required this.onSave,
    required this.onDateChanged,
    required this.onModeChanged,
  });

  @override
  State<_PaymentDialogContent> createState() => _PaymentDialogContentState();
}

class _PaymentDialogContentState extends State<_PaymentDialogContent> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: widget.amountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Amount (₹)',
              border: OutlineInputBorder(
                borderRadius: TeaAppTheme.defaultRadius,
              ),
              labelStyle: TeaAppTheme.textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text('Date: ', style: TeaAppTheme.textTheme.bodyMedium),
              TextButton(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: widget.selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    widget.onDateChanged(picked);
                  }
                },
                child: Text(
                  '${widget.selectedDate.day}/${widget.selectedDate.month}/${widget.selectedDate.year}',
                  style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
                    color: TeaAppTheme.leafGreen,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: widget.selectedMode,
            decoration: InputDecoration(
              labelText: 'Payment Mode',
              border: OutlineInputBorder(
                borderRadius: TeaAppTheme.defaultRadius,
              ),
              labelStyle: TeaAppTheme.textTheme.bodyMedium,
            ),
            items:
                ['Cash', 'UPI', 'Credit', 'Bank Transfer']
                    .map(
                      (mode) => DropdownMenuItem(
                        value: mode,
                        child: Text(
                          mode,
                          style: TeaAppTheme.textTheme.bodyMedium,
                        ),
                      ),
                    )
                    .toList(),
            onChanged: (value) => widget.onModeChanged(value!),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('Cancel', style: TeaAppTheme.textTheme.bodyMedium),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: widget.onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: TeaAppTheme.leafGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                ),
                child: Text(
                  'Add Payment',
                  style: TeaAppTheme.textTheme.labelLarge,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateRangePickerContent extends StatefulWidget {
  final DateTime startDate;
  final DateTime endDate;
  final VoidCallback onApply;
  final Function(DateTime, DateTime) onDateChanged;

  const _DateRangePickerContent({
    required this.startDate,
    required this.endDate,
    required this.onApply,
    required this.onDateChanged,
  });

  @override
  State<_DateRangePickerContent> createState() =>
      _DateRangePickerContentState();
}

class _DateRangePickerContentState extends State<_DateRangePickerContent> {
  late DateTime _startDate = widget.startDate;
  late DateTime _endDate = widget.endDate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text('Start Date', style: TeaAppTheme.textTheme.bodyMedium),
            subtitle: Text(
              '${_startDate.day}/${_startDate.month}/${_startDate.year}',
              style: TeaAppTheme.textTheme.bodyMedium,
            ),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _startDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                setState(() => _startDate = picked);
                widget.onDateChanged(_startDate, _endDate);
              }
            },
          ),
          ListTile(
            title: Text('End Date', style: TeaAppTheme.textTheme.bodyMedium),
            subtitle: Text(
              '${_endDate.day}/${_endDate.month}/${_endDate.year}',
              style: TeaAppTheme.textTheme.bodyMedium,
            ),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _endDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                setState(() => _endDate = picked);
                widget.onDateChanged(_startDate, _endDate);
              }
            },
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('Cancel', style: TeaAppTheme.textTheme.bodyMedium),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: widget.onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: TeaAppTheme.leafGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                ),
                child: Text('Apply', style: TeaAppTheme.textTheme.labelLarge),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BalanceCard extends StatelessWidget {
  final double balance;

  const BalanceCard(this.balance, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Container(
        width: double.infinity, // full width
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [TeaAppTheme.deepForestGreen, TeaAppTheme.leafGreen],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Current Balance",
              style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "₹${balance.toStringAsFixed(2)}",
              style: TeaAppTheme.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BalanceManagementSection extends StatelessWidget {
  final VoidCallback onAddPayment;
  final VoidCallback onGenerateReport;

  const BalanceManagementSection({
    super.key,
    required this.onAddPayment,
    required this.onGenerateReport,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Balance Management",
              style: TeaAppTheme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onAddPayment,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TeaAppTheme.leafGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: TeaAppTheme.defaultRadius,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: const Icon(
                      Icons.payment,
                      color: Colors.white,
                      size: 20,
                    ),
                    label: Text(
                      "Add Payment",
                      style: TeaAppTheme.textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onGenerateReport,
                style: ElevatedButton.styleFrom(
                  backgroundColor: TeaAppTheme.deepForestGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: const Icon(
                  Icons.assessment,
                  color: Colors.white,
                  size: 20,
                ),
                label: Text(
                  "Generate Report",
                  style: TeaAppTheme.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionHistoryList extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;
  final DateTime? startDate;
  final DateTime? endDate;

  const TransactionHistoryList(
    this.transactions,
    this.startDate,
    this.endDate, {
    super.key,
  });

  List<Map<String, dynamic>> _filterTransactions() {
    return transactions.where((t) {
      if (startDate == null || endDate == null) return true;
      final dateParts = t['date'].split('/');
      final date = DateTime(
        int.parse(dateParts[2]),
        int.parse(dateParts[1]),
        int.parse(dateParts[0]),
      );
      return date.isAfter(startDate!) && date.isBefore(endDate!);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredTransactions = _filterTransactions();
    final totalAmount = filteredTransactions.fold<double>(
      0,
      (sum, transaction) =>
          sum + (double.tryParse(transaction['amount'].toString()) ?? 0.0),
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Combined Total Amount + Filter button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Total Amount badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: TeaAppTheme.deepForestGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.payment, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      "₹${totalAmount.toStringAsFixed(2)}",
                      style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Filter button
              ElevatedButton.icon(
                onPressed:
                    () => _CustomerDetailScreenState()._showDateRangePicker(
                      context,
                    ),
                icon: Icon(
                  Icons.filter_list,
                  color: TeaAppTheme.creamWhite,
                  size: 16,
                ),
                label: Text(
                  "Filter",
                  style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: TeaAppTheme.leafGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Date range indicator (only shown when filtered)
          if (startDate != null && endDate != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                "Showing transactions from ${startDate!.day}/${startDate!.month}/${startDate!.year} to ${endDate!.day}/${endDate!.month}/${endDate!.year}",
                style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

          if (filteredTransactions.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "No transactions found",
                      style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    if (startDate != null && endDate != null)
                      Text(
                        "Try adjusting your date range",
                        style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                  ],
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredTransactions.length,
              itemBuilder: (context, index) {
                final transaction = filteredTransactions[index];
                final amount =
                    double.tryParse(transaction['amount'].toString()) ?? 0.0;

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: TeaAppTheme.leafGreen,
                      child: Icon(
                        transaction['paymentMode'] == 'Cash'
                            ? Icons.money
                            : transaction['paymentMode'] == 'UPI'
                            ? Icons.account_balance_wallet
                            : Icons.credit_card,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      "₹${amount.toStringAsFixed(2)}",
                      style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "${transaction['date']} • ${transaction['paymentMode']}",
                      style: TeaAppTheme.textTheme.bodyMedium,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class CupSalesHistoryList extends StatelessWidget {
  final List<Map<String, dynamic>> cupSales;
  final DateTime? startDate;
  final DateTime? endDate;

  const CupSalesHistoryList(
    this.cupSales,
    this.startDate,
    this.endDate, {
    super.key,
  });

  List<Map<String, dynamic>> _filterSales() {
    return cupSales.where((sale) {
      if (startDate == null || endDate == null) return true;
      final dateParts = sale['date'].split('/');
      final date = DateTime(
        int.parse(dateParts[2]),
        int.parse(dateParts[1]),
        int.parse(dateParts[0]),
      );
      return date.isAfter(startDate!) && date.isBefore(endDate!);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredSales = _filterSales();
    final totalCups = filteredSales.fold<int>(
      0,
      (sum, sale) => sum + (sale['quantity'] as int? ?? 0),
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Combined Total Cups + Filter button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Total Cups badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: TeaAppTheme.leafGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.local_cafe, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      "$totalCups cups",
                      style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Filter button
              ElevatedButton.icon(
                onPressed:
                    () => _CustomerDetailScreenState()._showDateRangePicker(
                      context,
                    ),
                icon: Icon(
                  Icons.filter_list,
                  color: TeaAppTheme.creamWhite,
                  size: 16,
                ),
                label: Text(
                  "Filter",
                  style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: TeaAppTheme.deepForestGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Date range indicator (only shown when filtered)
          if (startDate != null && endDate != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                "Showing sales from ${startDate!.day}/${startDate!.month}/${startDate!.year} to ${endDate!.day}/${endDate!.month}/${endDate!.year}",
                style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

          if (filteredSales.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.local_cafe_outlined,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "No cup sales found",
                      style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    if (startDate != null && endDate != null)
                      Text(
                        "Try adjusting your date range",
                        style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                  ],
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredSales.length,
              itemBuilder: (context, index) {
                final sale = filteredSales[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: TeaAppTheme.warmGold,
                      child: Icon(
                        Icons.local_cafe,
                        color: TeaAppTheme.creamWhite,
                      ),
                    ),
                    title: Text(
                      "${sale['quantity']} cups",
                      style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      sale['date'],
                      style: TeaAppTheme.textTheme.bodyMedium,
                    ),
                    trailing: Text(
                      "₹${(sale['quantity'] * 10).toStringAsFixed(2)}",
                      style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: TeaAppTheme.warmGold,
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
