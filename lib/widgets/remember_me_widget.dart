
import 'package:material_ui/material_ui.dart';

class RememberMeWidget extends StatelessWidget {
  const RememberMeWidget({
    super.key,
    required this.rememberMe,
    required this.onChanged,
  });

  final bool rememberMe;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: rememberMe,
      activeColor: Color(0xff163D2B),
      onChanged: onChanged,
    );
  }
}