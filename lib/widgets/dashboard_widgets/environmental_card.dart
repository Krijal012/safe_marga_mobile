import 'package:material_ui/material_ui.dart';
import 'package:safe_marga/theme/app_theme.dart';

class EnvironmentalCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const EnvironmentalCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: 165,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 20,
            child: Icon(
              icon,
              color: AppTheme.secondaryColor,
              size: 25,
            ),
          ),
          Positioned(
            left: 20,
            right: 8,
            top: 85,
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium,
            ),
          ),
          Positioned(
            left: 20,
            top: 110,
            child: Text(
              value,
              style: textTheme.titleLarge?.copyWith(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
