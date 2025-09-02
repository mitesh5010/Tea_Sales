import 'package:flutter/material.dart';
import 'package:tea_sales/core/theme/app_theme.dart';
import 'package:tea_sales/features/custom_bar/top_bar.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  DateTime _selectedDate = DateTime.now();
  String _selectedReportType = 'Daily';
  final List<String> _reportTypes = ['Daily', 'Weekly', 'Monthly', 'Yearly'];
  bool _showCups = true;

  final List<SalesData> _dailySales = [
    SalesData('Mon', 120, 84),
    SalesData('Tue', 180, 126),
    SalesData('Wed', 150, 105),
    SalesData('Thu', 220, 154),
    SalesData('Fri', 190, 133),
    SalesData('Sat', 250, 175),
    SalesData('Sun', 210, 147),
  ];

  final List<PieData> _paymentMethodData = [
    PieData('Cash', 65, TeaAppTheme.leafGreen),
    PieData('UPI', 25, TeaAppTheme.warmGold),
    PieData('Card', 10, TeaAppTheme.deepForestGreen),
  ];

  @override
  Widget build(BuildContext context) {
    final totalCups = _dailySales.fold<int>(0, (sum, data) => sum + data.cups);
    final totalAmount = _dailySales.fold<double>(
      0,
      (sum, data) => sum + data.amount,
    );

    return Scaffold(
      appBar: const TopBar(title: "Sales Reports"),
      body: Container(
        decoration: const BoxDecoration(
          gradient: TeaAppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildDateSelector(),
              const SizedBox(height: 20),
              _buildReportTypeSelector(),
              const SizedBox(height: 20),
              _buildSummaryCards(totalCups, totalAmount),
              const SizedBox(height: 20),
              _buildSalesChartToggle(),
              const SizedBox(height: 16),
              _buildSalesChart(),
              const SizedBox(height: 20),
              _buildPaymentMethodDistribution(),
              const SizedBox(height: 20),
              _buildExportButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Select Date:',
              style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton.icon(
              icon: Icon(Icons.calendar_today, color: TeaAppTheme.leafGreen),
              label: Text(
                '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
                  color: TeaAppTheme.leafGreen,
                ),
              ),
              onPressed: () async {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (pickedDate != null) {
                  setState(() => _selectedDate = pickedDate);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportTypeSelector() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final type in _reportTypes)
                ChoiceChip(
                  label: Text(type),
                  selected: type == _selectedReportType,
                  onSelected: (_) => setState(() => _selectedReportType = type),
                  backgroundColor: Colors.white,
                  selectedColor: TeaAppTheme.leafGreen,
                  labelStyle: TextStyle(
                    color:
                        type == _selectedReportType
                            ? Colors.white
                            : TeaAppTheme.darkBrown,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCards(int totalCups, double totalAmount) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            'Total Cups',
            '$totalCups',
            Icons.local_cafe,
            TeaAppTheme.warmGold,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            'Total Sales',
            '₹${totalAmount.toStringAsFixed(0)}',
            Icons.currency_rupee,
            TeaAppTheme.leafGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: TeaAppTheme.defaultRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: TeaAppTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: TeaAppTheme.darkBrown,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                color: TeaAppTheme.teaGreen,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesChartToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Show: ',
          style: TeaAppTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        ...['Cups', 'Amount'].map((label) {
          final selected = (label == 'Cups') == _showCups;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(label),
              selected: selected,
              onSelected: (_) => setState(() => _showCups = label == 'Cups'),
              selectedColor: TeaAppTheme.leafGreen,
              labelStyle: TextStyle(
                color: selected ? Colors.white : TeaAppTheme.darkBrown,
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSalesChart() {
    final maxValue =
        _showCups
            ? _dailySales.map((e) => e.cups).reduce((a, b) => a > b ? a : b)
            : _dailySales.map((e) => e.amount).reduce((a, b) => a > b ? a : b);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Sales Trend',
                style: TeaAppTheme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final data in _dailySales)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ), // spacing
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              _showCups ? '${data.cups}' : '₹${data.amount}',
                              style: TeaAppTheme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 16, // thin bar
                              height:
                                  (_showCups ? data.cups : data.amount) /
                                  maxValue *
                                  150,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    TeaAppTheme.leafGreen,
                                    TeaAppTheme.leafGreen.withOpacity(0.7),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data.day,
                              style: TeaAppTheme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodDistribution() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Payment Methods',
                style: TeaAppTheme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final data in _paymentMethodData)
                  Column(
                    children: [
                      SizedBox(
                        width: 70,
                        height: 70,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: data.value / 100,
                              backgroundColor: Colors.grey[200],
                              color: data.color,
                              strokeWidth: 8,
                            ),
                            Center(
                              child: Text(
                                '${data.value.toInt()}%',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: TeaAppTheme.darkBrown,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(data.label, style: TeaAppTheme.textTheme.bodySmall),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExportButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _showExportSuccess('PDF'),
            style: ElevatedButton.styleFrom(
              backgroundColor: TeaAppTheme.deepForestGreen,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: TeaAppTheme.defaultRadius,
              ),
            ),
            icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
            label: const Text(
              'Export as PDF',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _showExportSuccess('Excel'),
            style: ElevatedButton.styleFrom(
              backgroundColor: TeaAppTheme.leafGreen,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: TeaAppTheme.defaultRadius,
              ),
            ),
            icon: const Icon(Icons.table_chart, color: Colors.white),
            label: const Text(
              'Export as Excel',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  void _showExportSuccess(String format) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Report exported as $format successfully!',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: TeaAppTheme.leafGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: TeaAppTheme.defaultRadius),
      ),
    );
  }
}

class SalesData {
  final String day;
  final int cups;
  final double amount;

  SalesData(this.day, this.cups, this.amount);
}

class PieData {
  final String label;
  final double value;
  final Color color;

  PieData(this.label, this.value, this.color);
}
