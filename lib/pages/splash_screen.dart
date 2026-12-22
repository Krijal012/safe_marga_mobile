import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/widgets/button_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F5),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/icons/logo.png',
                  width: 280,
                  height: 257,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 30),

                const Text(
                  'Monitoring Today. Protecting Tomorrow.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF163D2B),
                  ),
                ),

                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ButtonWidget(
                    buttonText: 'Get Started',
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        '/onboarding'
                        );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}