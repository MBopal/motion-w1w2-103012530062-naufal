class CatalogHeader {
  final String shopName;
  final String tagline;
  final String imagePath;
  final String? description;
  final String sectionTitle;
  final String ctaLabel;

  const CatalogHeader({
    required this.shopName,
    required this.tagline,
    required this.imagePath,
    this.description,
    required this.sectionTitle,
    required this.ctaLabel,
  });
}

class FoodItem {
  final String name;
  final String category;
  final int price;
  final double rating;
  final String imagePath;
  final String? badge;

  const FoodItem({
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.imagePath,
    this.badge,
  });
}

double calculateAverageRating(List<FoodItem> items) {
  if (items.isEmpty) return 0.0;
  double total = 0;
  for (final item in items) {
    total += item.rating;
  }
  return total / items.length;
}

int calculateAveragePrice(List<FoodItem> items) {
  if (items.isEmpty) return 0;
  int total = 0;
  for (final item in items) {
    total += item.price;
  }
  return total ~/ items.length;
}

String formatRupiah(int price) =>
    'Rp ${price.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.')}';

String getRatingStatus(double rating) =>
    rating >= 4.7 ? 'Wajib Coba' : 'Favorit';
