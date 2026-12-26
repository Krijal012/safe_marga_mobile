import 'package:material_ui/material_ui.dart';

class UserDashboardPage extends StatefulWidget {
  const UserDashboardPage({super.key});

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends State<UserDashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
                // Dashboard sections
                Row(
                  children: [
                    Image.asset(
                      'assets/icons/logo.png',
                      width: 45,
                      height: 45,
                      fit: .contain,
                    ),

                    const SizedBox(width: 12),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "SafeMarga",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .bold,
                              color: Color(0xFF163D2B),
                            ),
                            ),
                            Text(
                              'Landslide Monitoring',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey
                              ),
                            ),
                        ],
                      ),
                    ),

                    IconButton(
                      onPressed: (){},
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
                    fontWeight: .bold,
                    color: Color(0xFF172033),
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Here is your monitoring ovewview',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey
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
                    )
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
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Selected Location',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Sindhupalchowk, Nepal',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: .bold,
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

            ],
          ),
        ),
      ),
    );
  }
}