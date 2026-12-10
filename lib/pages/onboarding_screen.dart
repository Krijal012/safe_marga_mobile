import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/login_screen.dart';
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
      "description":
          "Monitor landslide-prone areas and stay informed about potential risks",
    },
    {
      "title": "Smart Sensor Monitoring",
      "description":
          "Monitor environmental conditions through connected sensors",
    },
    {
      "title": "Stay Safe with Alerts",
      "description":
          "Receive alerts when potential landslide risks are detected",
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
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            children: [

              SizedBox(height: 20),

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

                        // Logo
                        Image.asset(
                          'assets/icons/logo.png',
                          width: 220,
                          height: 200,
                          fit: BoxFit.contain,
                        ),

                        SizedBox(height: 30),

                        // Title
                        Text(
                          pages[index]["title"]!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 23,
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
                            fontSize: 16,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              SizedBox(height: 20),

              // Progress Bar
              LinearProgressIndicator(
                value: currentPage / 2,
                minHeight: 5,
                backgroundColor: Color(0xFFD9DEDC),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xFF168BFF),
                ),
              ),

              SizedBox(height: 25),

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

              SizedBox(height: 25),

              // Next / Get Started button
              SizedBox(
                width: double.infinity,
                child: ButtonWidget(
                  buttonText:
                      currentPage == 2 ? "Get Started" : "Next",
                  onPressed: () {
                    if (currentPage < 2) {
                      pageController.nextPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
