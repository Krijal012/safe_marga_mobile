import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 150),

              Image.asset(
                'assets/icons/logo.png',
                width: 280,
                height: 257,
              ),

              SizedBox(height: 30),

              // Animated Progress Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: Duration(seconds: 3),

                  onEnd: (){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(),
                      ),
                      );
                  },

                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      value: value,
                      minHeight: 4,
                      backgroundColor: Color(0xFFD9DEDC),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF168BFF)
                      ),
                    );
                  },
                ),
              ),

              Text(
                "Connecting to sensor...",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF163D2B),
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}