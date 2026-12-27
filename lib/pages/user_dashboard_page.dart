import 'package:material_ui/material_ui.dart';

class UserDashboardPage extends StatefulWidget {
  const UserDashboardPage({super.key});

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends State<UserDashboardPage> {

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
            ],
          ),
        ),
      ),
    );
  }
}
