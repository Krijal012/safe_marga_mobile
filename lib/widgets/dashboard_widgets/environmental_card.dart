import 'package:material_ui/material_ui.dart';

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
    return Container(
      height: 165,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE5E9EC),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 20,
            child: Icon(
              icon,
              color: const Color(0xFF087A5B),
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
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
          Positioned(
            left: 20,
            top: 110,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172033),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
