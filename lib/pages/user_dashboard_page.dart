import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/alerts_screen.dart';
import 'package:safe_marga/pages/map_screen.dart';
import 'package:safe_marga/pages/profile_screen.dart';

class UserDashboardPage extends StatefulWidget {
  const UserDashboardPage({super.key});

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends State<UserDashboardPage> {
  int _selectedIndex = 0;

  // Lazily built so state/context are available when screens are constructed.
  List<Widget> get _screens => [
        _buildHomeContent(),
        const MapScreen(),
        const AlertsScreen(),
        const ProfileScreen(),
      ];

  // Reusable Environmental Condition Card
  Widget _buildCard(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      height: 165,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE5E9EC),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 20,
            child: Icon(
              icon,
              color: const Color(0xFF087A5B),
              size: 25,
            ),
          ),
          Positioned(
            left: 20,
            right: 8,
            top: 85,
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
          Positioned(
            left: 20,
            top: 110,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172033),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Nearby Map (image-based)
  Widget _buildNearbyMap() {
    return Container(
      width: double.infinity,
      height: 205,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.asset(
        'assets/images/nearby_map.png',
        fit: BoxFit.cover,
      ),
    );
  }

  // Risk legend
  Widget _buildLegend(
    String title,
    Color backgroundColor,
    Color textColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Existing dashboard UI moved into this method (Home tab content).
  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dashboard Header
            Row(
              children: [
                Image.asset(
                  'assets/icons/logo.png',
                  width: 45,
                  height: 45,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SafeMarga',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF163D2B),
                        ),
                      ),
                      Text(
                        'Landslide Monitoring',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none,
                    size: 27,
                    color: Color(0xFF163D2B),
                  ),
                ),
              ],
            ),

            // Greeting Section
            const SizedBox(height: 30),
            const Text(
              'Good Morning!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172033),
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Here is your monitoring overview',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 25),

            // Selected Location Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFFE0E8E2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F0EA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.location_on,
                      color: Color(0xFF163D2B),
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Selected Location',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Sindhupalchowk, Nepal',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF163D2B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: Color(0xFF163D2B),
                    size: 26,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Current Risk Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0EA),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Current Risk Status',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF163D2B),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3CD),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'Moderate',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF96500F),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBEA),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFF5E6A8),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.warning_amber_rounded,
                          color: Color(0xFFA6530A),
                          size: 35,
                        ),
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Moderate Risk',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF163D2B),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Simulated monitoring status based on demonstration sensor readings.',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Divider(
                    color: Color(0xFFD1E8DC),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Updated using demonstration sensor readings.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF087A5B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Environmental Conditions Heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Environmental Conditions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Details',
                    style: TextStyle(
                      color: Color(0xFF087A5B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // First Row of Cards
            Row(
              children: [
                Expanded(
                  child: _buildCard(
                    Icons.cloud_outlined,
                    'Rainfall',
                    '42 mm',
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildCard(
                    Icons.water_drop_outlined,
                    'Soil Moisture',
                    '68%',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Second Row of Cards
            Row(
              children: [
                Expanded(
                  child: _buildCard(
                    Icons.bar_chart,
                    'Ground Movement',
                    '2.1 mm',
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildCard(
                    Icons.wb_sunny_outlined,
                    'Temperature',
                    '24°C',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Nearby Risk Zones Heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Nearby Risk Zones',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172033),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF087A5B),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'All Locations',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Map',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Map Area
            _buildNearbyMap(),
            const SizedBox(height: 12),

            // Risk Level Legend
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFFE5E9EC),
                ),
              ),
              child: Row(
                children: [
                  _buildLegend(
                    'Low',
                    const Color(0xFFD1F5E8),
                    const Color(0xFF087A5B),
                  ),
                  const SizedBox(width: 10),
                  _buildLegend(
                    'Moderate',
                    const Color(0xFFFFF1C7),
                    const Color(0xFF96500F),
                  ),
                  const SizedBox(width: 10),
                  _buildLegend(
                    'High',
                    const Color(0xFFFFE0E7),
                    const Color(0xFFB4234D),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Recent Alerts Heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Alerts',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172033),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF087A5B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Recent Alert Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color(0xFFE5E9EC),
                ),
              ),
              child: Row(
                children: [
                  // Warning Icon
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFBEA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      color: Color(0xFFD18A16),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Alert Information
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Elevated Rainfall Detected',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF172033),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Station 02 demonstration alert',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),

                  // Moderate Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1C7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Moderate',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF96500F),
                      ),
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