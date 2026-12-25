import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/widgets/text_field_widget.dart';
import 'package:safe_marga/widgets/button_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final passwordController = TextEditingController();

  // Variable
  bool isPasswordVisible = false;

  // Globalkey
  final formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  void _navigateToLogin() {
    Navigator.pop(context);
  }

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
                        key: formkey,
                        child: Column(
                          crossAxisAlignment: .center,
                          children: [
                            SizedBox(height: 75),

                            // Logo
                            Center(
                              child: Image.asset(
                                "assets/icons/logo.png",
                                width: 120,
                                height: 100,
                                fit: .contain,
                              ),
                            ),

                            // Title
                            Text(
                              "Create your Account",
                              style: TextStyle(
                                fontSize: 38,
                                fontWeight: .bold,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            // Subtitle
                            Text(
                              "Join SafeMarga to monitor landslide risks and stay informed.",
                              textAlign: .center,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            SizedBox(height: 40),

                            Align(
                              alignment: .centerLeft,
                              child: Text("Full Name"),
                            ),

                            SizedBox(height: 15),

                            TextFieldWidget(
                              hintText: "Enter your full name",
                              keyboardType: TextInputType.name,
                              prefixIcon: Icons.person_outline,
                              obscureText: false,

                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your full name";
                                }

                                if (value.length < 3) {
                                  return "Name must contain at least 3 characters";
                                }

                                return null;
                              },

                              suffixIcon: null,
                            ),

                            SizedBox(height: 15),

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

                                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                    .hasMatch(value)) {
                                  return "Please enter a valid email";
                                }

                                return null;
                              },
                              suffixIcon: null,
                            ),

                            SizedBox(height: 15),

                            Align(
                              alignment: .centerLeft,
                              child: Text("Phone Number"),
                            ),

                            SizedBox(height: 15),

                            TextFieldWidget(
                              hintText: "Enter your phone number",
                              keyboardType: TextInputType.phone,
                              prefixIcon: Icons.call_outlined,
                              obscureText: false,

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your phone number";
                                }

                                if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                                  return "Phone number must contain exactly 10 digits";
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
                              controller: passwordController,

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

                            Align(
                              alignment: .centerLeft,
                              child: Text("Confirm Password"),
                            ),

                            SizedBox(height: 15),

                            TextFieldWidget(
                              hintText: "Confirm your password",
                              keyboardType: TextInputType.text,
                              prefixIcon: Icons.lock_outline,
                              obscureText: !isPasswordVisible,

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please confirm your password";
                                }

                                if (value != passwordController.text) {
                                  return "Passwords do not match";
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

                            SizedBox(
                              width: double.infinity,
                              child: ButtonWidget(
                                buttonText: "Register",
                                onPressed: () {
                                  if (formkey.currentState!.validate()) {
                                    _navigateToLogin();
                                  }
                                },
                              ),
                            ),

                            SizedBox(height: 15),

                            Row(
                              mainAxisAlignment: .center,
                              children: [
                                Text("Already have an account?"),

                                TextButton(
                                  onPressed: _navigateToLogin,
                                  child: Text("Login here"),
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
