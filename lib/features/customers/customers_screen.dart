import 'package:flutter/material.dart';
import 'package:tea_sales/features/custom_bar/top_bar.dart';
import 'customer_detail_screen.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final List<Map<String, dynamic>> customers = [
    {
      "name": "Ramesh Patel",
      "phone": "9876543210",
      "address": "Navrangpura, Ahmedabad",
      "balance": 120.0,
      "transactions": [
        {"type": "sale", "amount": 200, "date": "2025-08-20"},
        {"type": "payout", "amount": 80, "date": "2025-08-22"},
      ],
    },
    {
      "name": "Sita Sharma",
      "phone": "9988776655",
      "address": "Maninagar, Ahmedabad",
      "balance": 50.0,
      "transactions": [
        {"type": "sale", "amount": 50, "date": "2025-08-21"},
      ],
    },
  ];
  final TextEditingController _searchController = TextEditingController();

  void _addCustomer(String name, String phone, String address) {
    setState(() {
      customers.add({
        "name": name,
        "phone": phone,
        "address": address,
        "balance": 0.0,
        "transactions": [],
      });
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$name added successfully!"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showAddCustomerDialog() {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final addressCtrl = TextEditingController();

    showDialog(
      context: context,
      builder:
          (ctx) => Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Add Customer",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _inputField(nameCtrl, "Customer Name", Icons.person),
                  const SizedBox(height: 16),
                  _inputField(
                    phoneCtrl,
                    "Phone Number",
                    Icons.phone,
                    keyboard: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  _inputField(
                    addressCtrl,
                    "Address",
                    Icons.location_on,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(ctx),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameCtrl.text.isNotEmpty &&
                                phoneCtrl.text.isNotEmpty) {
                              _addCustomer(
                                nameCtrl.text,
                                phoneCtrl.text,
                                addressCtrl.text,
                              );
                              Navigator.pop(ctx);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text("Save"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  static Widget _inputField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType keyboard = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.teal),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.teal, width: 2),
        ),
      ),
    );
  }

  void _openCustomerDetails(Map<String, dynamic> customer) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CustomerDetailScreen(customer: customer),
      ),
    );
    if (result != null) setState(() {});
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: "Search customers...",
          prefixIcon: const Icon(Icons.search, color: Colors.teal),
          suffixIcon:
              _searchController.text.isNotEmpty
                  ? IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.clear, color: Colors.grey),
                  )
                  : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Total Customers: $count",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.teal,
          ),
        ),
        ElevatedButton(
          onPressed: _showAddCustomerDialog,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text("New"),
        ),
      ],
    );
  }

  Widget _balanceChip(double balance) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        "₹${balance.abs()}",
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomNavigationBarHeight = MediaQuery.of(context).padding.bottom;
    String searchText = _searchController.text.toLowerCase();
    List<Map<String, dynamic>> filtered =
        customers
            .where(
              (c) =>
                  c["name"].toLowerCase().contains(searchText) ||
                  c["phone"].contains(searchText),
            )
            .toList();

    return Scaffold(
      appBar: const TopBar(title: "Customers"),
      body: Padding(
        padding: EdgeInsets.only(bottom: bottomNavigationBarHeight),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: _buildSearchBar(),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildHeader(filtered.length),
            ),
            const SizedBox(height: 10),
            Expanded(
              child:
                  filtered.isEmpty
                      ? const Center(
                        child: Text(
                          "No customers found",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      )
                      : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filtered.length,
                        itemBuilder: (ctx, i) {
                          var customer = filtered[i];
                          return Card(
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              onTap: () => _openCustomerDetails(customer),
                              contentPadding: const EdgeInsets.all(12),
                              title: Text(
                                customer["name"],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              trailing: _balanceChip(customer["balance"]),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
