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
  'Makanan Berat': Icons.rice_bowl,
  'Mie & Kuah': Icons.ramen_dining,
  'Camilan': Icons.bakery_dining,
};

const Map<String, Color> categoryColors = {
  'Makanan Berat': Colors.deepOrange,
  'Mie & Kuah': Colors.teal,
  'Camilan': Colors.amber,
};

const List<FoodItem> favoriteFoods = [
  FoodItem(
    name: 'Ayam Geprek Sambal Matah',
    category: 'Makanan Berat',
    price: 22000,
    rating: 4.8,
    badge: 'Pedas Nagih',
  ),
  FoodItem(
    name: 'Mie Ayam Bakso Komplit',
    category: 'Mie & Kuah',
    price: 18000,
    rating: 4.7,
    badge: 'Porsi Jumbo',
  ),
  FoodItem(
    name: 'Ketoprak Telur Dadar',
    category: 'Makanan Berat',
    price: 16000,
    rating: 4.5,
  ),
  FoodItem(
    name: 'Martabak Manis Keju Cokelat',
    category: 'Camilan',
    price: 30000,
    rating: 4.9,
    badge: 'Best Seller',
  ),
];
