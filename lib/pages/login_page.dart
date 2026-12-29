import 'package:material_ui/material_ui.dart';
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 480,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: constraints.maxWidth < 360 ? 16 : 25,
                        vertical: 20,
                      ),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: .center,
                          children: [
                            SizedBox(height: 35),

                            // Logo
                            Center(
                              child: Image.asset(
                                'assets/icons/logo.png',
                                width: 130,
                                height: 110,
                                fit: .contain,
                              ),
                            ),

                            SizedBox(height: 20),

                            // Title
                            Text(
                              "Welcome Back",
                              textAlign: .center,
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: .bold,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            SizedBox(height: 10),

                            // Subtitle
                            Text(
                              "Sign in to monitor landslide risks and stay informed.",
                              textAlign: .center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            SizedBox(height: 35),

                            Align(
                              alignment: .centerLeft,
                              child: Text(
                                "Email Address",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: .w600,
                                  color: Color(0xFF163D2B),
                                ),
                              ),
                            ),

                            SizedBox(height: 10),

                            TextFieldWidget(
                              hintText: "Enter your email address",
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icons.email_outlined,
                              obscureText: false,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your email";
                                }

                                final email = value.trim();

                                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                    .hasMatch(email)) {
                                  return "Please enter a valid email";
                                }

                                return null;
                              },
                              suffixIcon: null,
                            ),

                            SizedBox(height: 20),

                            Align(
                              alignment: .centerLeft,
                              child: Text(
                                "Password",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: .w600,
                                  color: Color(0xFF163D2B),
                                ),
                              ),
                            ),

                            SizedBox(height: 10),

                            TextFieldWidget(
                              hintText: "Enter your password",
                              keyboardType: TextInputType.text,
                              prefixIcon: Icons.lock_outline,
                              obscureText: !isPasswordVisible,

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your password";
                                }
                                return null;
                              },

                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isPasswordVisible = !isPasswordVisible;
                                  });
                                },

                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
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
                                      },
                                    ),

                                    Text("Remember Me"),
                                  ],
                                ),

                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/forgot-password',
                                    );
                                  },
                                  child: Text("Forgot Password?"),
                                ),
                              ],
                            ),

                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ButtonWidget(
                                buttonText: "Login",
                                onPressed: () {
                                  // checking validation
                                  if (formKey.currentState!.validate()) {
                                    // runs the program when validation are valid
                                    print("Login Successful");

                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/dashboard',
                                    );
                                  } else {
                                    // runs the program when validation fails
                                    print("Please check your inputs");
                                  }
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
                                    Navigator.pushNamed(context, '/register');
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
              ),
            );
          },
        ),
      ),
    );
  }
}
