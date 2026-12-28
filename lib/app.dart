import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/forgot_password_screen.dart';
import 'package:safe_marga/pages/login_screen.dart';
import 'package:safe_marga/pages/onboarding_screen.dart';
import 'package:safe_marga/pages/register_screen.dart';
import 'package:safe_marga/pages/splash_screen.dart';
import 'package:safe_marga/pages/user_dashboard_page.dart';
import 'package:safe_marga/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      initialRoute: '/',

      routes: {
        '/': (context) => SplashScreen(),
        '/onboarding': (context) => OnboardingScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/forgot-password': (context) => ForgotPasswordScreen(),
        '/dashboard': (context) => UserDashboardPage(),
      },
    );
  }
}
