import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/alerts_screen.dart';
import 'package:safe_marga/pages/map_screen.dart';
import 'package:safe_marga/pages/profile_screen.dart';
import 'package:safe_marga/widgets/dashboard_widgets/alert_card.dart';
import 'package:safe_marga/widgets/dashboard_widgets/dashboard_header.dart';
import 'package:safe_marga/widgets/dashboard_widgets/environmental_conditions.dart';
import 'package:safe_marga/widgets/dashboard_widgets/location_card.dart';
import 'package:safe_marga/widgets/dashboard_widgets/nearby_risk_zones.dart';
import 'package:safe_marga/widgets/dashboard_widgets/recent_alerts.dart';
import 'package:safe_marga/widgets/dashboard_widgets/risk_status_card.dart';

class UserDashboardPage extends StatefulWidget {
  const UserDashboardPage({super.key});

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends State<UserDashboardPage> {
  int _selectedIndex = 0;

  List<Widget> get _screens => [
    _buildHomeContent(),
    const MapScreen(),
    const AlertsScreen(),
    const ProfileScreen(),
  ];

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DashboardHeader(),

            const SizedBox(height: 25),

            const LocationCard(),

            const SizedBox(height: 20),

            const RiskStatusCard(),

            const SizedBox(height: 25),

            // Environmental Conditions (extracted widget — heading + 4 cards)
            const EnvironmentalConditions(),

            const SizedBox(height: 25),

            // Nearby Risk Zones (extracted widget — heading + map + legend)
            const NearbyRiskZones(),

            const SizedBox(height: 25),

            // Recent Alerts Heading
            const AlertCard(),

            const SizedBox(height: 10),

            // Recent Alert Card
            const RecentAlerts(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = _screens;
    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF087A5B),
        unselectedItemColor: Colors.blueGrey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
