import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/alerts_screen.dart';
import 'package:safe_marga/pages/map_screen.dart';
import 'package:safe_marga/pages/profile_screen.dart';
import 'package:safe_marga/pages/user_dashboard_page.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {

  // selected index
  int _selectedIndex = 0;

  // List of Screens
  List<Widget> lstBottomScreen = [
    const UserDashboardPage(),
    const MapScreen(),
    const AlertsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: lstBottomScreen[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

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

        currentIndex: _selectedIndex,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        selectedItemColor: const Color(0xFF087A5B),
        unselectedItemColor: Colors.blueGrey,
      ),
    );
  }
}