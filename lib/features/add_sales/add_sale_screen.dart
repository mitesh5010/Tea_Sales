import 'package:flutter/material.dart';
import 'package:tea_sales/core/theme/app_theme.dart';
import 'package:tea_sales/features/custom_bar/top_bar.dart';

class AddSaleScreen extends StatefulWidget {
  const AddSaleScreen({super.key});

  @override
  State<AddSaleScreen> createState() => _AddSaleScreenState();
}

class _AddSaleScreenState extends State<AddSaleScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  DateTime _selectedDate = DateTime.now();

  // Preloaded customer list (you can load this from DB later)
  final List<String> customers = ["Ramesh", "Suresh", "Mahesh", "Kamlesh"];
  String? selectedCustomer;

  int totalCups = 0;
  final TextEditingController notesController = TextEditingController();

  late AnimationController _animController;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeInOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void _addCups(int cups) {
    setState(() {
      totalCups += cups;
      if (totalCups < 0) totalCups = 0; // prevent negative
    });
  }

  void _saveSale() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("✅ Sale Added: $selectedCustomer - $totalCups Cups"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeIn,
      child: Scaffold(
        appBar: const TopBar(title: "Add Sale"),
        body: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).padding.bottom),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildDateSelector(),
                // 👤 Customer Dropdown
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: DropdownButtonFormField<String>(
                      value: selectedCustomer,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        labelText: "Select Customer",
                      ),
                      items:
                          customers
                              .map(
                                (name) => DropdownMenuItem(
                                  value: name,
                                  child: Text(name),
                                ),
                              )
                              .toList(),
                      onChanged:
                          (val) => setState(() => selectedCustomer = val),
                      validator:
                          (val) =>
                              val == null ? "Please select a customer" : null,
                    ),
                  ),
                ),

                // const SizedBox(height: 20),
                // 🧾 Total Cups Display + Quick Buttons
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          "Total Cups",
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            color: TeaAppTheme.deepForestGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // const SizedBox(height: 12),

                        // ➖ Counter Row ➕
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle,
                                size: 36,
                                color: Colors.red,
                              ),
                              onPressed: () => _addCups(-1),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Text(
                                "$totalCups",
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium?.copyWith(
                                  color: TeaAppTheme.leafGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.add_circle,
                                size: 36,
                                color: TeaAppTheme.leafGreen,
                              ),
                              onPressed: () => _addCups(1),
                            ),
                          ],
                        ),

                        // const SizedBox(height: 16),

                        // ⚡ Quick Add Buttons
                        Wrap(
                          spacing: 12,
                          children: [
                            _cupButton("+5", () => _addCups(5)),
                            _cupButton("+10", () => _addCups(10)),
                            _cupButton(
                              "-5",
                              () => _addCups(-5),
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // const SizedBox(height: 20),

                // 📝 Notes (Optional)
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: TeaAppTheme.defaultRadius,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: TextFormField(
                      controller: notesController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.note_alt),
                        labelText: "Notes (optional)",
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 🌈 Save Button
                GradientButton(
                  text: "Save Sale",
                  onPressed: _saveSale,
                  height: 50, // medium size button
                ),
              ],
            ),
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
            TextButton(
              onPressed: () async {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (pickedDate != null) {
                  setState(() {
                    _selectedDate = pickedDate;
                  });
                }
              },
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: TeaAppTheme.leafGreen, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                    style: TeaAppTheme.textTheme.bodyLarge?.copyWith(
                      color: TeaAppTheme.leafGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  // 🔘 Reusable Cup Buttons
  Widget _cupButton(String label, VoidCallback onPressed, {Color? color}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? TeaAppTheme.leafGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: onPressed,
      child: Text(label, style: const TextStyle(fontSize: 16)),
    );
  }
}
