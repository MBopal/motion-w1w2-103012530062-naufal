import 'package:material_ui/material_ui.dart';
import '../models/food_model.dart';

class CatalogStatsBar extends StatelessWidget {
  final int totalMenu;
  final double averageRating;
  final int averagePrice;

  const CatalogStatsBar({
    super.key,
    required this.totalMenu,
    required this.averageRating,
    required this.averagePrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatColumn(label: 'Total Menu', value: '$totalMenu'),
          _StatColumn(
            label: 'Rata-rata Rating',
            value: averageRating.toStringAsFixed(1),
          ),
          _StatColumn(
            label: 'Rata-rata Harga',
            value: formatRupiah(averagePrice),
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;

  const _StatColumn({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
