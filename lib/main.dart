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
        colorSchemeSeed: const Color(0xFFEA6A24),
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
      backgroundColor: const Color(0xFFFAF8F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Editorial Greeting & Photographic Hero Banner
              CatalogHeaderCard(
                header: catalogHeader,
                totalMenu: totalMenu,
                averageRating: avgRating,
              ),

              const SizedBox(height: 18),

              // 2. Statistics Section (3 Airy Metric Tiles)
              CatalogStatsBar(
                totalMenu: totalMenu,
                averageRating: avgRating,
                averagePrice: avgPrice,
              ),

              const SizedBox(height: 24),

              // 3. Food Item 2x2 Photo Grid Section
              Row(
                children: [
                  Expanded(
                    child: Text(
                      catalogHeader.sectionTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1C1917),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Text(
                  //   '$totalMenu Menu',
                  //   style: const TextStyle(
                  //     fontSize: 13,
                  //     fontWeight: FontWeight.w600,
                  //     color: Color(0xFFEA6A24),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(height: 14),

              for (int i = 0; i < favoriteFoods.length; i += 2) ...[
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: FoodItemCard(
                          food: favoriteFoods[i],
                          onSelect: () => debugPrint(
                            'Memilih menu: ${favoriteFoods[i].name} (${formatRupiah(favoriteFoods[i].price)})',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: i + 1 < favoriteFoods.length
                            ? FoodItemCard(
                                food: favoriteFoods[i + 1],
                                onSelect: () => debugPrint(
                                  'Memilih menu: ${favoriteFoods[i + 1].name} (${formatRupiah(favoriteFoods[i + 1].price)})',
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
                if (i + 2 < favoriteFoods.length) const SizedBox(height: 12),
              ],

              const SizedBox(height: 22),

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
