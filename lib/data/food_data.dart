import 'package:material_ui/material_ui.dart';
import '../models/food_model.dart';

const CatalogHeader catalogHeader = CatalogHeader(
  shopName: "Naufal's Food Picks",
  tagline: 'Kurasi Kuliner Favorit Bandung',
  imagePath: 'assets/images/food_banner.png',
  description: null,
  sectionTitle: 'Daftar Menu Favorit',
  ctaLabel: 'Rekomendasikan Menu Lain',
);

const Map<String, IconData> categoryIcons = {
  'Makanan Berat': Icons.rice_bowl_rounded,
  'Mie & Kuah': Icons.ramen_dining_rounded,
  'Camilan': Icons.bakery_dining_rounded,
};

const Map<String, Color> categoryColors = {
  'Makanan Berat': Color(0xFFEA6A24),
  'Mie & Kuah': Color(0xFF0F766E),
  'Camilan': Color(0xFFD97706),
};

const List<FoodItem> favoriteFoods = [
  FoodItem(
    name: 'Ayam Geprek Sambal Matah',
    category: 'Makanan Berat',
    price: 22000,
    rating: 4.8,
    imagePath: 'assets/images/ayam_geprek.jpg',
    badge: 'Pedas Nagih',
  ),
  FoodItem(
    name: 'Mie Ayam Bakso Komplit',
    category: 'Mie & Kuah',
    price: 18000,
    rating: 4.7,
    imagePath: 'assets/images/mie_ayam.jpg',
    badge: 'Porsi Jumbo',
  ),
  FoodItem(
    name: 'Ketoprak Telur Dadar',
    category: 'Makanan Berat',
    price: 16000,
    rating: 4.5,
    imagePath: 'assets/images/ketoprak.jpg',
  ),
  FoodItem(
    name: 'Martabak Manis Keju Cokelat',
    category: 'Camilan',
    price: 30000,
    rating: 4.9,
    imagePath: 'assets/images/martabak.jpg',
    badge: 'Best Seller',
  ),
];
