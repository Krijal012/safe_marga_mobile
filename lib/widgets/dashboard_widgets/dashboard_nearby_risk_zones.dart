import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

class NearbyRiskZones extends StatelessWidget {
  const NearbyRiskZones({super.key});

  Widget _buildLegend(
    BuildContext context,
    String title,
    Color backgroundColor,
    Color textColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: 11,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nearby Risk Zones',
          style: textTheme.titleLarge?.copyWith(color: AppTheme.primaryColor),
        ),

        const SizedBox(height: 15),

        Container(
          width: double.infinity,
          height: 205,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(
            'assets/images/nearby_map.png',
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLegend(
              context,
              'Low',
              AppTheme.lowRiskBackgroundColor,
              AppTheme.lowRiskColor,
            ),
            const SizedBox(width: 8),
            _buildLegend(
              context,
              'Moderate',
              AppTheme.moderateRiskBackgroundColor,
              AppTheme.moderateRiskColor,
            ),
            const SizedBox(width: 8),
            _buildLegend(
              context,
              'High',
              AppTheme.highRiskBackgroundColor,
              AppTheme.highRiskColor,
            ),
          ],
        ),
      ],
    );
  }
}
