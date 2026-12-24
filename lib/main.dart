import 'package:material_ui/material_ui.dart';
import 'data/food_data.dart';
import 'models/food_model.dart';
import 'widgets/catalog_cta_button.dart';
import 'widgets/catalog_header_card.dart';
import 'widgets/catalog_stats_bar.dart';
import 'widgets/food_item_card.dart';

void main() => runApp(const MotionShowcaseApp());

class MotionShowcaseApp extends StatelessWidget {
  const MotionShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Motion Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: const FoodShowcasePage(),
    );
  }
}

class FoodShowcasePage extends StatelessWidget {
  const FoodShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final int totalMenu = favoriteFoods.length;
    final double avgRating = calculateAverageRating(favoriteFoods);
    final int avgPrice = calculateAveragePrice(favoriteFoods);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Section
              const CatalogHeaderCard(header: catalogHeader),

              const SizedBox(height: 16),

              // 2. Statistics Section (3 Columns)
              CatalogStatsBar(
                totalMenu: totalMenu,
                averageRating: avgRating,
                averagePrice: avgPrice,
              ),

              const SizedBox(height: 22),

              // 3. Food Item List Section
              Text(
                catalogHeader.sectionTitle,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              for (final food in favoriteFoods)
                FoodItemCard(
                  food: food,
                  onSelect: () => debugPrint(
                    'Memilih menu: ${food.name} (${formatRupiah(food.price)})',
                  ),
                ),

              const SizedBox(height: 16),

              // 4. Bottom Primary Action Button
              CatalogCtaButton(
                label: catalogHeader.ctaLabel,
                onPressed: () => debugPrint(
                  'Aksi utama ditekan: ${catalogHeader.ctaLabel} ($totalMenu item tampil)',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
