import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/widgets/button_widget.dart';
import 'package:safe_marga/widgets/text_field_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final passwordController = TextEditingController();

  // Variables
  bool isPasswordVisible = false;
  String? selectedGender;

  // Global Key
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
                            const SizedBox(height: 75),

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
                            Center(
                              child: const Text(
                                "Create your Account",
                                textAlign: .center,
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: .bold,
                                  color: Color(0xff163D2B),
                                ),
                              ),
                            ),

                            // Subtitle
                            const Text(
                              "Join SafeMarga to monitor landslide risks and stay informed.",
                              textAlign: .center,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            const SizedBox(height: 40),

                            // Full Name
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Full Name"),
                            ),

                            const SizedBox(height: 15),

                            TextFieldWidget(
                              hintText: "Enter your full name",
                              keyboardType: TextInputType.name,
                              prefixIcon: Icons.person_outline,
                              obscureText: false,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your full name";
                                }

                                if (value.trim().length < 3) {
                                  return "Name must contain at least 3 characters";
                                }

                                return null;
                              },
                              suffixIcon: null,
                            ),

                            const SizedBox(height: 15),

                            // Email
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Email Address"),
                            ),

                            const SizedBox(height: 15),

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

                            const SizedBox(height: 15),

                            // Phone Number
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Phone Number"),
                            ),

                            const SizedBox(height: 15),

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

                            const SizedBox(height: 15),

                            // Gender
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Gender"),
                            ),

                            const SizedBox(height: 15),

                            DropdownButtonFormField<String>(
                              initialValue: selectedGender,
                              decoration: InputDecoration(
                                hintText: "Select your gender",
                                prefixIcon: const Icon(
                                  Icons.person_outline,
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 17,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(
                                    color: Color(0xff163D2B),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(
                                    color: Color(0xff163D2B),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(
                                    color: Color(0xff163D2B),
                                    width: 1.5,
                                  ),
                                ),
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: "Male",
                                  child: Text("Male"),
                                ),
                                DropdownMenuItem(
                                  value: "Female",
                                  child: Text("Female"),
                                ),
                                DropdownMenuItem(
                                  value: "Other",
                                  child: Text("Other"),
                                ),
                                DropdownMenuItem(
                                  value: "Prefer not to say",
                                  child: Text("Prefer not to say"),
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedGender = value;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please select your gender";
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 15),

                            // Location
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Location"),
                            ),

                            const SizedBox(height: 15),

                            TextFieldWidget(
                              hintText: "Enter your location",
                              keyboardType: TextInputType.streetAddress,
                              prefixIcon: Icons.location_on_outlined,
                              obscureText: false,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your location";
                                }

                                return null;
                              },
                              suffixIcon: null,
                            ),

                            const SizedBox(height: 15),

                            // Password
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Password"),
                            ),

                            const SizedBox(height: 15),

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

                            const SizedBox(height: 15),

                            // Confirm Password
                            const Align(
                              alignment: .centerLeft,
                              child: Text("Confirm Password"),
                            ),

                            const SizedBox(height: 15),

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

                            const SizedBox(height: 15),

                            // Register Button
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

                            const SizedBox(height: 15),

                            // Login Navigation
                            Row(
                              mainAxisAlignment: .center,
                              children: [
                                const Text("Already have an account?"),

                                TextButton(
                                  onPressed: _navigateToLogin,
                                  child: const Text("Login here"),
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
