import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/pages/forgot_password_screen.dart';
import 'package:safe_marga/pages/register_screen.dart';
import 'package:safe_marga/pages/user_dashboard_page.dart';
import 'package:safe_marga/widgets/button_widget.dart';
import 'package:safe_marga/widgets/remember_me_widget.dart';
import 'package:safe_marga/widgets/text_field_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Variable
  bool isPasswordVisible = false;
  bool rememberMe = false;

  // GlobalKey
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: .center,
                children: [
                  SizedBox(height: 75),

                  // Logo
                  Center(
                    child: Image.asset(
                      'assets/icons/logo.png',
                      width: 120,
                      height: 100,
                      fit: .contain,
                    ),
                  ),

                  SizedBox(height: 15),

                  // Title
                  Text(
                    "Welcome Back",
                    textAlign: .center,
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: .bold,
                      color: Color(0xff163D2B),
                    ),
                  ),

                  SizedBox(height: 12),

                  // Subtitle
                  Text(
                    "Sign in to monitor landslide risks and stay informed.",
                    textAlign: .center,
                    style: TextStyle(fontSize: 15, color: Color(0xff163D2B)),
                  ),

                  SizedBox(height: 40),

                  Align(
                    alignment: .centerLeft,
                    child: Text("Email Address"),
                  ),

                  SizedBox(height: 15),

                  TextFieldWidget(
                    hintText: "Enter your email address",
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your email";
                      }

                      if (!value.contains("@") || !value.contains(".")) {
                        return "Please enter a valid email";
                      }

                      return null;
                    },
                    suffixIcon: null,
                  ),

                  SizedBox(height: 15),

                  Align(
                    alignment: .centerLeft,
                    child: Text("Password"),
                  ),

                  SizedBox(height: 15),

                  TextFieldWidget(
                    hintText: "Enter your password",
                    keyboardType: TextInputType.text,
                    prefixIcon: Icons.lock_outline,
                    obscureText: !isPasswordVisible,

                    validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your password";
                          }

                          if (!RegExp(r'[A-Z]').hasMatch(value)) {
                            return "Please include at least one uppercase character";
                          }

                          if (!RegExp(r'[a-z]').hasMatch(value)) {
                            return "Please include at least one lowercase character";
                          }

                          if (!RegExp(r'[0-9]').hasMatch(value)) {
                            return "Please include at least one number";
                          }

                          if (!RegExp(r'[^a-zA-Z0-9]').hasMatch(value)) {
                            return "Please include at least one symbol";
                          }

                          if (value.length <= 8) {
                            return "Password must be more than 8 characters";
                          }

                          return null;
                    },
                    
                    suffixIcon: IconButton(
                      onPressed: (){
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },

                      icon: Icon(
                        isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off
                      ),
                      ),
                      ),
                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: .min,
                        children: [
                          RememberMeWidget(
                            rememberMe: rememberMe,
                            onChanged: (value) {
                              setState(() {
                                rememberMe = value ?? false;
                              });
                            }
                            ),

                          Text("Remember Me"),
                        ],
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(context) => ForgotPasswordScreen(),
                            )
                          );
                        },
                        child: Text("Forgot Password?"),
                      ),
                    ],
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: ButtonWidget(
                      buttonText: "Login",
                      onPressed: () {
                        // checking validation
                        if (formKey.currentState!.validate()) {
                          // runs the program when validation are valid
                          print("Login Successful");
                        } else {
                          // runs the program when validation fails
                          print("Please check your inputs");
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UserDashboardPage(),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text("Don't have an account?"),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(context) => RegisterScreen(),
                            )
                          );
                        },
                        child: Text("Register Here"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}