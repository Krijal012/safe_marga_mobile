import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(
              'assets/icons/logo.png',
              width: 45,
              height: 45,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SafeMarga',
                    style: textTheme.titleLarge,
                  ),
                  Text(
                    'Landslide Monitoring',
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none,
                size: 27,
                color: AppTheme.primaryColor,
              ),
            ),
          ],
        ),

        const SizedBox(height: 30),

        Text(
          'Good Morning!',
          style: textTheme.headlineSmall?.copyWith(fontSize: 28),
        ),
        const SizedBox(height: 5),
        Text(
          'Here is your monitoring overview',
          style: textTheme.bodyMedium,
        ),
      ],
    );
  }
}
