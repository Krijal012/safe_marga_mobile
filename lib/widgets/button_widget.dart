import 'package:material_ui/material_ui.dart';

class ButtonWidget extends StatelessWidget {

  final VoidCallback onPressed;

  const ButtonWidget({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF163D2B),
        foregroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 40,
          vertical: 15,
        ),
      ),
      onPressed: onPressed,
      child: Text(
        "Get Started",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
