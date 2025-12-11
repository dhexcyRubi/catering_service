import 'package:catering_services/features/dashboard/presentation/pages/my_bookings_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../features/booking/presentation/pages/booking_form_page.dart';
import '../../../../features/quotation/presentation/pages/quotation_page.dart';
import '../../../../features/catalog/presentation/pages/catalog_page.dart';
import '../../../../features/auth/presentation/pages/login_page.dart';// Import My Bookings

class ClientDashboardPage extends StatefulWidget {
  const ClientDashboardPage({super.key});

  @override
  State<ClientDashboardPage> createState() => _ClientDashboardPageState();
}

class _ClientDashboardPageState extends State<ClientDashboardPage> {
  int _selectedIndex = 0;

  // The screens for the bottom navigation
  static final List<Widget> _pages = <Widget>[
    const _ClientHomeGrid(),
    const CatalogPage(),
    const _ClientProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// --- TAB 1: HOME GRID ---
class _ClientHomeGrid extends StatelessWidget {
  const _ClientHomeGrid();

  @override
  Widget build(BuildContext context) {
    // Get the current user's email to personalize the greeting
    final user = FirebaseAuth.instance.currentUser;
    final String displayName = user?.email?.split('@')[0] ?? "Guest";

    return Scaffold(
      backgroundColor: Colors.grey[50], // Light background for modern feel
      body: CustomScrollView(
        slivers: [
          // 1. Modern Sliver App Bar with Gradient
          SliverAppBar(
            expandedHeight: 180.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blueAccent, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, bottom: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, size: 35, color: Colors.blueAccent),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Hello, $displayName!",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Ready to plan your event?",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 2. The Dashboard Grid
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _DashboardCard(
                  title: "Book Event",
                  icon: Icons.calendar_month, // Correct Icon
                  color: Colors.blue,
                  description: "Schedule catering",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingFormPage())),
                ),
                _DashboardCard(
                  title: "Price Calculator",
                  icon: Icons.calculate,
                  color: Colors.green,
                  description: "Get instant quote",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuotationPage())),
                ),
                _DashboardCard(
                  title: "Our Menu",
                  icon: Icons.restaurant_menu,
                  color: Colors.orange,
                  description: "Browse dishes",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CatalogPage())),
                ),
                _DashboardCard(
                  title: "My Bookings",
                  icon: Icons.history,
                  color: Colors.purple,
                  description: "Track status",
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MyBookingsPage())),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- TAB 2: PROFILE VIEW ---
class _ClientProfileView extends StatelessWidget {
  const _ClientProfileView();

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(user?.email ?? "Guest User", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            const Text("Client Account", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () => _logout(context),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SHARED WIDGET: DASHBOARD CARD ---
class _DashboardCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36, color: color),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}