import 'package:material_ui/material_ui.dart';

import '../models/food_model.dart';

class CatalogHeaderCard extends StatelessWidget {
  final CatalogHeader header;
  final int totalMenu;
  final double averageRating;

  const CatalogHeaderCard({
    super.key,
    required this.header,
    required this.totalMenu,
    required this.averageRating,
  });

  @override
  Widget build(BuildContext context) {
    const Color accentOrange = Color(0xFFEA6A24);
    const Color darkInk = Color(0xFF1C1917);
    const Color mutedInk = Color(0xFF78716C);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Editorial top greeting (borderless on warm canvas)
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text(
                  //   header.tagline,
                  //   style: const TextStyle(
                  //     fontSize: 13,
                  //     fontWeight: FontWeight.w600,
                  //     color: mutedInk,
                  //   ),
                  // ),
                  const SizedBox(height: 4),
                  Text(
                    header.shopName,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      height: 1.15,
                      color: darkInk,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accentOrange,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: accentOrange.withAlpha(70),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.local_dining_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Hero section label
        // Row(
        //   children: [
        //     const Expanded(
        //       child: Text(
        //         'Daftar Menu Favorit',
        //         maxLines: 1,
        //         overflow: TextOverflow.ellipsis,
        //         style: TextStyle(
        //           fontSize: 16,
        //           fontWeight: FontWeight.w800,
        //           color: darkInk,
        //         ),
        //       ),
        //     ),
        //     const SizedBox(width: 8),
        //     // Text(
        //     //   'Bandung',
        //     //   style: TextStyle(
        //     //     fontSize: 13,
        //     //     fontWeight: FontWeight.w600,
        //     //     color: accentOrange.withAlpha(230),
        //     //   ),
        //     // ),
        //   ],
        // ),
        const SizedBox(height: 12),

        // Photographic Hero Banner Card with dark gradient overlay
        Container(
          height: 196,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x221C1917),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(header.imagePath, fit: BoxFit.cover),
                // Multi-stop dark gradient for effortless white-text legibility
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [
                        Color(0xE614100D),
                        Color(0x9914100D),
                        Color(0x2614100D),
                      ],
                      stops: [0.0, 0.55, 1.0],
                    ),
                  ),
                ),

                // Top-right floating burnt-orange rating pill
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accentOrange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          averageRating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom-left curated description & menu count
                Positioned(
                  left: 18,
                  right: 72,
                  bottom: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Makanan saya sebagai anak kos🥲',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        header.description ?? 'Kumpulan menu andalan yang wajib dicoba saat duit udah seret ni.',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.35,
                          color: Colors.white.withAlpha(220),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Row(
                      //   children: [
                      //     Icon(
                      //       Icons.local_fire_department_rounded,
                      //       size: 15,
                      //       color: Colors.orange.shade300,
                      //     ),
                      //     const SizedBox(width: 5),
                      //     Text(
                      //       '$totalMenu menu terkurasi',
                      //       style: const TextStyle(
                      //         fontSize: 12,
                      //         fontWeight: FontWeight.w600,
                      //         color: Colors.white,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                ),

                // Bottom-right white circular icon badge
                Positioned(
                  right: 14,
                  bottom: 14,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.bookmark_rounded,
                      size: 19,
                      color: darkInk,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
