import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.location_on,
              color: AppTheme.primaryColor,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selected Location',
                  style: textTheme.bodySmall,
                ),
                SizedBox(height: 5),
                Text(
                  'Sindhupalchowk, Nepal',
                  style: textTheme.titleMedium,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down,
            color: AppTheme.primaryColor,
            size: 26,
          ),
        ],
      ),
    );
  }
}
