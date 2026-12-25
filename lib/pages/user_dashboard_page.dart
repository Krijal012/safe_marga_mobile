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
            ],
          ),
        ),
      ),
    );
  }
}