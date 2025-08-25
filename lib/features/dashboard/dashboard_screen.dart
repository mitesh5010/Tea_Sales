import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tea_sales/core/theme/app_theme.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Dashboard",
            style: TeaAppTheme.textTheme.headlineLarge?.copyWith(color: Colors.white)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: TeaAppTheme.primaryGradient),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add-sale'),
        backgroundColor: Colors.brown,
        child: const Icon(
          Icons.local_cafe, // Tea cup icon
          size: 28,
          color: Colors.white,
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: TeaAppTheme.backgroundGradient),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSloganCard(),
              const SizedBox(height: 20),
              _buildTodaysSalesCard(),
              const SizedBox(height: 16),
              _buildMiniStatsRow(),
              const SizedBox(height: 24),
              _buildRecentActivities(),
              const SizedBox(height: 100), // space for FAB
            ],
          ),
        ),
      ),
    );
  }

  // ☕️ Slogan Card
  Widget _buildSloganCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: TeaAppTheme.cardGradient,
        borderRadius: TeaAppTheme.defaultRadius,
        boxShadow: TeaAppTheme.defaultShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("“Every Sip Counts”",
              style: TeaAppTheme.textTheme.displayMedium?.copyWith(color: TeaAppTheme.deepForestGreen)),
          const SizedBox(height: 8),
          Text("Brewing happiness, one cup at a time.",
              style: TeaAppTheme.textTheme.bodyLarge),
        ],
      ),
    );
  }

  // 💰 Today's Sales
  Widget _buildTodaysSalesCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: TeaAppTheme.primaryGradient,
        borderRadius: TeaAppTheme.defaultRadius,
        boxShadow: TeaAppTheme.defaultShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Today's Sales",
                style: TeaAppTheme.textTheme.bodyLarge?.copyWith(color: Colors.white70)),
            const SizedBox(height: 6),
            Text("₹1,250",
                style: TeaAppTheme.textTheme.displayLarge?.copyWith(color: Colors.white)),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.trending_up, size: 16, color: TeaAppTheme.warmGold),
                const SizedBox(width: 4),
                Text("+12% from yesterday",
                    style: TeaAppTheme.textTheme.bodyMedium?.copyWith(color: TeaAppTheme.warmGold)),
              ],
            )
          ]),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.analytics, color: Colors.white, size: 32),
          )
        ],
      ),
    );
  }

  // 📊 Mini Stats Row (Cups + Customers)
  Widget _buildMiniStatsRow() {
    return Row(
      children: [
        Expanded(child: _buildMiniCard("Cups Today", "84", Icons.local_drink, TeaAppTheme.leafGreen)),
        const SizedBox(width: 16),
        Expanded(child: _buildMiniCard("Customers", "156", Icons.people, TeaAppTheme.warmGold)),
      ],
    );
  }

  Widget _buildMiniCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: TeaAppTheme.cardGradient,
        borderRadius: TeaAppTheme.defaultRadius,
        boxShadow: TeaAppTheme.defaultShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(icon, color: color, size: 28),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.arrow_upward, color: color, size: 14),
            )
          ]),
          const SizedBox(height: 10),
          Text(value,
              style: TeaAppTheme.textTheme.headlineLarge?.copyWith(color: TeaAppTheme.darkBrown)),
          Text(title,
              style: TeaAppTheme.textTheme.bodyMedium?.copyWith(color: TeaAppTheme.teaGreen)),
        ],
      ),
    );
  }

  // 🕒 Recent Activities
  Widget _buildRecentActivities() {
    final activities = [
      {"title": "Earl Grey sold", "time": "2 min ago", "amount": "₹180"},
      {"title": "Green Tea sold", "time": "5 min ago", "amount": "₹120"},
      {"title": "Masala Chai sold", "time": "12 min ago", "amount": "₹80"},
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Recent Activities", style: TeaAppTheme.textTheme.headlineLarge),
      const SizedBox(height: 12),
      ...activities.map((activity) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: TeaAppTheme.defaultRadius,
              boxShadow: [
                BoxShadow(
                    color: TeaAppTheme.deepForestGreen20,
                    blurRadius: 6,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: TeaAppTheme.mintGreen20,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.local_cafe, color: TeaAppTheme.deepForestGreen, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(activity["title"]!,
                            style: TeaAppTheme.textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600)),
                        Text(activity["time"]!,
                            style: TeaAppTheme.textTheme.bodyMedium
                                ?.copyWith(color: TeaAppTheme.leafGreen)),
                      ]),
                ),
                Text(activity["amount"]!,
                    style: TeaAppTheme.textTheme.bodyLarge
                        ?.copyWith(color: TeaAppTheme.leafGreen, fontWeight: FontWeight.bold)),
              ],
            ),
          )),
    ]);
  }
}
