import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({
    super.key,
    required this.hintText,
    required this.keyboardType,
    required this.prefixIcon,
    required this.obscureText,
    required this.validator,
    required this.suffixIcon,
    this.controller,
  });

  final String hintText;
  final TextInputType keyboardType;
  final IconData prefixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,

      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(
          prefixIcon,
          color: AppTheme.primaryColor,
        ),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
