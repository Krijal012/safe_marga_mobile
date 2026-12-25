import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/widgets/button_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F5),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxHeight < 650;

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/icons/logo.png',
                        width: constraints.maxWidth * 0.70,
                        height: isSmallScreen ? 190 : 230,
                        fit: BoxFit.contain,
                      ),

                      SizedBox(height: isSmallScreen ? 18 : 25),

                      Text(
                        'Monitoring Today. Protecting Tomorrow.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmallScreen ? 17 : 20,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF163D2B),
                        ),
                      ),

                      SizedBox(height: isSmallScreen ? 20 : 28),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ButtonWidget(
                          buttonText: 'Get Started',
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              '/onboarding',
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
