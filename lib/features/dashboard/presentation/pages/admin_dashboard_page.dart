import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../features/catalog/presentation/pages/catalog_page.dart';
import '../../../../features/auth/presentation/pages/login_page.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const _AdminHomeGrid(),
    const CatalogPage(), // Admin can edit menu (logic to be added later)
    const _ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Admin'),
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Catalog'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _AdminHomeGrid extends StatelessWidget {
  const _AdminHomeGrid();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Panel"), actions: [
        IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
      ]),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context, "Admin User", "Manage Business"),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _DashboardCard(
                  title: "Manage Orders",
                  icon: Icons.list_alt,
                  color: Colors.purple,
                  onTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("View All Orders (Coming Soon)")));
                  },
                ),
                _DashboardCard(
                  title: "Menu Catalog",
                  icon: Icons.restaurant,
                  color: Colors.orange,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CatalogPage())),
                ),
                _DashboardCard(
                  title: "Sales Report",
                  icon: Icons.bar_chart,
                  color: Colors.blue,
                  onTap: () {},
                ),
                _DashboardCard(
                  title: "Settings",
                  icon: Icons.settings,
                  color: Colors.grey,
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String name, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.blue.shade50,
      child: Row(
        children: [
          const CircleAvatar(radius: 30, child: Icon(Icons.admin_panel_settings)),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hello, $name", style: Theme.of(context).textTheme.titleLarge),
              Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            ],
          )
        ],
      ),
    );
  }
}

// Reuse your _ProfileView and _DashboardCard from previous code here
// (Or extract them to a shared widgets file to avoid duplication)
class _ProfileView extends StatelessWidget {
  const _ProfileView();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () async {
          await FirebaseAuth.instance.signOut();
          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginPage()), (route) => false);
        },
        child: const Text("Logout Admin"),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title; final IconData icon; final Color color; final VoidCallback onTap;
  const _DashboardCard({required this.title, required this.icon, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}