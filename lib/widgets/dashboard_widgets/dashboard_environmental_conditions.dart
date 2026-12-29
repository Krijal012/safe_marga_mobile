import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

import 'dashboard_environmental_card.dart';

class EnvironmentalConditions extends StatelessWidget {
  const EnvironmentalConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Environmental Conditions',
          style: textTheme.titleLarge?.copyWith(color: AppTheme.primaryColor),
        ),

        const SizedBox(height: 15),

        Row(
          children: [
            Expanded(
              child: EnvironmentalCard(
                icon: Icons.water_drop,
                title: 'Rainfall',
                value: '42 mm',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: EnvironmentalCard(
                icon: Icons.grass,
                title: 'Soil Moisture',
                value: '68%',
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: EnvironmentalCard(
                icon: Icons.trending_up,
                title: 'Ground Movement',
                value: '2.1 mm',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: EnvironmentalCard(
                icon: Icons.thermostat,
                title: 'Temperature',
                value: '24°C',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
