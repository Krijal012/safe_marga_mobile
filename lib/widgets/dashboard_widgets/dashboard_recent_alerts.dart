import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

import 'dashboard_alert_card.dart';

class RecentAlerts extends StatelessWidget {
  const RecentAlerts({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Alerts',
              style: textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'See All',
                style: textTheme.bodySmall?.copyWith(
                  color: AppTheme.secondaryColor,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        const AlertCard(),
      ],
    );
  }
}
