import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/widgets/button_widget.dart';
import 'package:safe_marga/widgets/text_field_widget.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 50),

                            Center(
                              child: Image.asset(
                                "assets/icons/logo.png",
                                width: 120,
                                height: 100,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 15),

                            const Text(
                              "Forgot Your Password?",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            const SizedBox(height: 34),

                            const Text(
                              "No worries! Enter your registered email address "
                              "and we'll help you reset your password.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff163D2B),
                              ),
                            ),

                            const SizedBox(height: 22),

                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text("Email Address"),
                            ),

                            const SizedBox(height: 8),

                            TextFieldWidget(
                              hintText: "Enter your registered email",
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icons.email_outlined,
                              obscureText: false,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your email";
                                }

                                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                    .hasMatch(value.trim())) {
                                  return "Please enter a valid email";
                                }

                                return null;
                              },
                              suffixIcon: null,
                            ),

                            const SizedBox(height: 8),

                            SizedBox(
                              width: double.infinity,
                              child: ButtonWidget(
                                buttonText: "Send Reset Link",
                                onPressed: () {
                                  if (!formKey.currentState!.validate()) {
                                    return;
                                  }

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Password reset isn't connected yet.",
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xff163D2B),
                                textStyle: const TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),

                              child: const Text("Back to Login"),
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
