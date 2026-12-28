import 'package:material_ui/material_ui.dart';

class ButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String buttonText;

  const ButtonWidget({
    super.key,
    required this.onPressed,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(buttonText),
    );
  }
}
