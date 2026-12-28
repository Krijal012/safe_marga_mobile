import 'package:material_ui/material_ui.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Alert Screen',
          style: TextStyle(
            fontSize: 22
          ),
          ),
      ),
    );
  }
}