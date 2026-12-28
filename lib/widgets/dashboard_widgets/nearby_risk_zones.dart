import 'package:material_ui/material_ui.dart';

class NearbyRiskZones extends StatelessWidget {
  const NearbyRiskZones({super.key});

  Widget _buildLegend(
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
        style: TextStyle(
          fontSize: 11,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Nearby Risk Zones',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF163D2B),
          ),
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
              'Low',
              const Color(0xFFE1F3E8),
              const Color(0xFF16834A),
            ),
            const SizedBox(width: 8),
            _buildLegend(
              'Moderate',
              const Color(0xFFFFF1D6),
              const Color(0xFFB7791F),
            ),
            const SizedBox(width: 8),
            _buildLegend(
              'High',
              const Color(0xFFFDE2E2),
              const Color(0xFFB91C1C),
            ),
          ],
        ),
      ],
    );
  }
}
