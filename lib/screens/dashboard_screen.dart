import 'package:flutter/material.dart';

const deepTeal = Color(0xFF005253);
const mintGreen = Color(0xFF00B98B);
const paleBackground = Color(0xFFF1F8F3);

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: paleBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Column(
              children: [
                _header(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Expanded(child: _timeTile('7:00 AM', 'Time In', Icons.login)),
                          const SizedBox(width: 10),
                          Expanded(child: _timeTile('7:00 PM', 'Time Out', Icons.logout)),
                        ]),
                        const SizedBox(height: 18),
                        _balanceCard(),
                        const SizedBox(height: 23),
                        const Text('Activities', style: TextStyle(color: deepTeal, fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 13),
                        const _ActivityRow(icon: Icons.shopping_bag_outlined, title: 'Today', subtitle: 'Food purchase', amount: '- ₱450.00', color: Color(0xFF83D7E8)),
                        const _ActivityRow(icon: Icons.wallet_outlined, title: 'Yesterday', subtitle: 'Wallet top up', amount: '+ ₱2,000.00', color: Color(0xFF3D9BEF)),
                        const _ActivityRow(icon: Icons.receipt_long_outlined, title: '20 Oct', subtitle: 'Cash payment', amount: '- ₱240.00', color: Color(0xFF2678E8)),
                      ],
                    ),
                  ),
                ),
                NavigationBar(
                  selectedIndex: _selectedTab,
                  onDestinationSelected: (index) {
                    setState(() => _selectedTab = index);
                    if (index == 3) {
                      Navigator.pop(context);
                    } else if (index != 0) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(['Home', 'History', 'Settings', 'Log out'][index])));
                    }
                  },
                  destinations: const [
                    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                    NavigationDestination(icon: Icon(Icons.history), label: 'History'),
                    NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
                    NavigationDestination(icon: Icon(Icons.logout), label: 'Log out'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
    decoration: const BoxDecoration(color: deepTeal, borderRadius: BorderRadius.vertical(bottom: Radius.circular(28))),
    child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: deepTeal)),
        SizedBox(width: 10),
        Expanded(child: Text('Hi, Welcome back!', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600))),
        Icon(Icons.notifications_none, color: Colors.white),
      ]),
      SizedBox(height: 22),
      Text('Your schedule', style: TextStyle(color: Colors.white70, fontSize: 12)),
    ]),
  );

  Widget _timeTile(String time, String label, IconData icon) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Icon(icon, size: 15, color: mintGreen), const SizedBox(width: 6), Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54))]),
      const SizedBox(height: 7),
      Text(time, style: const TextStyle(color: deepTeal, fontSize: 15, fontWeight: FontWeight.bold)),
    ]),
  );

  Widget _balanceCard() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF14D9A5), mintGreen]), borderRadius: BorderRadius.circular(20)),
    child: Stack(children: [
      const Positioned(right: 0, top: 0, child: Icon(Icons.account_balance_wallet_outlined, color: Colors.white30, size: 58)),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('TOTAL BALANCE', style: TextStyle(color: Colors.white, fontSize: 10, letterSpacing: 1)),
        SizedBox(height: 5),
        Text('₱ 8,500.00', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        SizedBox(height: 13),
        Row(children: [Icon(Icons.trending_up, color: Colors.white, size: 15), SizedBox(width: 5), Text('Good job! Keep saving.', style: TextStyle(color: Colors.white, fontSize: 11))]),
      ]),
    ]),
  );
}

class _ActivityRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final Color color;
  const _ActivityRow({required this.icon, required this.title, required this.subtitle, required this.amount, required this.color});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(children: [
      Container(width: 38, height: 38, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: Colors.white, size: 20)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: deepTeal, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 3),
        Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 10)),
      ])),
      Text(amount, style: const TextStyle(color: deepTeal, fontSize: 11, fontWeight: FontWeight.bold)),
    ]),
  );
}
