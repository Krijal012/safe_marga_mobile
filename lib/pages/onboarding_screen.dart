import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/widgets/button_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // Creating PageController
  final PageController pageController = PageController();

  // Current page variable
  int currentPage = 0;

  // List of screen details
  final List<Map<String, String>> pages = [
    {
      "title": "Welcome to SafeMarga",
      "description": "Monitor landslide-prone areas and stay informed about potential risks",
      'image': 'assets/images/onboarding_welcome.jpg',
    },
    {
      "title": "Smart Sensor Monitoring",
      "description":
          "Monitor environmental conditions through connected sensors",
      'image': 'assets/images/onboarding_monitoring.jpg',
    },
    {
      "title": "Stay Safe with Alerts",
      "description":
          "Receive alerts when potential landslide risks are detected",
      'image': 'assets/images/onboarding_alerts.jpg',
    },
  ];

  // Dispose controller
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxHeight < 650;

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: constraints.maxWidth < 360 ? 16 : 25,
                vertical: isSmallScreen ? 12 : 20,
              ),
              child: Column(
                children: [
                  SizedBox(height: isSmallScreen ? 12 : 20),

                  // PageView builder
                  Expanded(
                    child: PageView.builder(
                      controller: pageController,
                      itemCount: pages.length,

                      // On page changed
                      onPageChanged: (index) {
                        setState(() {
                          currentPage = index;
                        });
                      },

                      itemBuilder: (context, index) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: isSmallScreen ? 15 : 30),

                            Image.asset(
                              pages[index]["image"]!,
                              width: constraints.maxWidth * 0.75,
                              height: isSmallScreen ? 170 : 250,
                              fit: BoxFit.contain,
                            ),

                            SizedBox(height: isSmallScreen ? 15 : 30),

                            Text(
                              pages[index]["title"]!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 20 : 23,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF163D2B),
                              ),
                            ),

                            SizedBox(height: 15),

                            // Description
                            Text(
                              pages[index]["description"]!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 16,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 20),

                  // Progress Bar
                  LinearProgressIndicator(
                    value: (currentPage + 1) / pages.length,
                    minHeight: 5,
                    backgroundColor: Color(0xFFD9DEDC),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF163D2B),
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 15 : 25),

                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pages.length,
                      (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          width: currentPage == index ? 25 : 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: currentPage == index
                                ? Color(0xFF163D2B)
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 15 : 25),

                  // Next / Get Started button
                  SizedBox(
                    width: double.infinity,
                    child: ButtonWidget(
                      buttonText: currentPage == 2 ? "Get Started" : "Next",
                      onPressed: () {
                        if (currentPage < 2) {
                          pageController.nextPage(
                            duration: Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.pushReplacementNamed(context, '/login');
                        }
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
