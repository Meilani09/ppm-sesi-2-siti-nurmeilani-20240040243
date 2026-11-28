import 'package:flutter/material.dart';

void main() {
  runApp(const PpmProductApp());
}

class AppColors {
  static const Color terracotta = Color(0xFFB85C38);
  static const Color cocoa = Color(0xFF5C4033);
  static const Color deepBrown = Color(0xFF3E2B20);
  static const Color cream = Color(0xFFF7F0E3);
  static const Color sand = Color(0xFFE8D9BF);
  static const Color olive = Color(0xFF7D8F5B);
  static const Color mustard = Color(0xFFD9A441);
}

class PpmProductApp extends StatelessWidget {
  const PpmProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PPM Sesi 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.terracotta,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.cream,
        useMaterial3: true,
      ),
      home: const ProductProfilePage(),
    );
  }
}

class ProductProfilePage extends StatelessWidget {
  const ProductProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PPM Sesi 2 - Siti Nurmeilani 20240040243'),
        backgroundColor: AppColors.cocoa,
        foregroundColor: AppColors.cream,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ProfileCard(
            name: 'Siti Nurmeilani',
            nim: '20240040243',
            studyClass: 'Teknik Informatika / TI24D',
          ),
          SizedBox(height: 18),
          PromoBanner(),
          SizedBox(height: 18),
          ProductCard(),
        ],
      ),
    );
  }
}

// Kartu profil dibuat StatelessWidget karena datanya tidak berubah.
class ProfileCard extends StatelessWidget {
  final String name;
  final String nim;
  final String studyClass;

  const ProfileCard({
    super.key,
    required this.name,
    required this.nim,
    required this.studyClass,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.sand, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 34,
              backgroundColor: AppColors.sand,
              child: Icon(Icons.person, size: 38, color: AppColors.cocoa),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepBrown,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text('NIM: $nim',
                      style: const TextStyle(color: AppColors.cocoa)),
                  Text(studyClass,
                      style: const TextStyle(color: AppColors.cocoa)),
                  const SizedBox(height: 7),
                  Row(
                    children: List.generate(
                      5,
                      (_) => const Icon(Icons.star,
                          color: AppColors.mustard, size: 19),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Banner promo menggunakan Stack dan Positioned sesuai instruksi tugas.
class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.terracotta, AppColors.cocoa],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          // Lingkaran dekoratif di latar belakang.
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withAlpha(30),
              ),
            ),
          ),
          const Positioned(
            left: 18,
            top: 18,
            child: Icon(Icons.edit_note, color: AppColors.cream, size: 38),
          ),
          const Positioned(
            left: 66,
            top: 18,
            child: Text(
              'PROMO ALAT TULIS',
              style: TextStyle(
                color: AppColors.cream,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ),
          const Positioned(
            left: 66,
            top: 48,
            child: Text(
              'Diskon spesial untuk perlengkapan kantor!',
              style: TextStyle(color: AppColors.sand),
            ),
          ),
          Positioned(
            right: 14,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.mustard,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'HEMAT 20%',
                style: TextStyle(
                  color: AppColors.deepBrown,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Model sederhana untuk pilihan warna sampul buku.
class CoverVariant {
  final String name;
  final Color color;
  const CoverVariant(this.name, this.color);
}

// Kartu produk menggunakan StatefulWidget karena like, jumlah, dan varian berubah.
class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final String productName = 'Buku Tulis Kraft A5';
  final String category = 'Alat Tulis Kantor';
  final int price = 15000;

  static const List<CoverVariant> variants = [
    CoverVariant('Cokelat Kraft', Color(0xFFA67B5B)),
    CoverVariant('Hijau Zaitun', AppColors.olive),
    CoverVariant('Terakota', AppColors.terracotta),
    CoverVariant('Krem Pasir', Color(0xFFD9C4A0)),
  ];

  bool isFavorite = false;
  int likeCount = 0;
  int quantity = 1;
  int selectedVariant = 0;

  String formatRupiah(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      final remaining = digits.length - i - 1;
      if (remaining > 0 && remaining % 3 == 0) {
        buffer.write('.');
      }
    }
    return 'Rp$buffer';
  }

  Color darken(Color color) {
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness((hsl.lightness - 0.25).clamp(0.0, 1.0)).toColor();
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
      likeCount += isFavorite ? 1 : -1;
    });
  }

  void decreaseQuantity() {
    if (quantity > 1) {
      setState(() => quantity--);
    }
  }

  void increaseQuantity() {
    setState(() => quantity++);
  }

  void addToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.cocoa,
        content: Text(
          '$productName (${variants[selectedVariant].name}) sebanyak $quantity berhasil ditambahkan ke keranjang.',
          style: const TextStyle(color: AppColors.cream),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int totalPrice = price * quantity;
    final CoverVariant variant = variants[selectedVariant];

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.sand, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area gambar produk, warnanya berubah mengikuti varian yang dipilih.
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              height: 170,
              width: double.infinity,
              decoration: BoxDecoration(
                color: variant.color.withAlpha(70),
                borderRadius: BorderRadius.circular(14),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: Icon(
                  Icons.menu_book_rounded,
                  key: ValueKey(selectedVariant),
                  size: 96,
                  color: darken(variant.color),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepBrown,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category,
                        style: const TextStyle(color: AppColors.cocoa),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Favorite',
                  onPressed: toggleFavorite,
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      key: ValueKey(isFavorite),
                      color: isFavorite ? AppColors.terracotta : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              formatRupiah(price),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.terracotta,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text('Like: $likeCount',
                style: const TextStyle(color: AppColors.cocoa)),
            const Divider(height: 26, color: AppColors.sand),

            // Pilihan warna sampul.
            Text(
              'Warna sampul: ${variant.name}',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.deepBrown,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: List.generate(variants.length, (i) {
                final selected = i == selectedVariant;
                return ChoiceChip(
                  label: Text(variants[i].name),
                  selected: selected,
                  showCheckmark: false,
                  avatar: CircleAvatar(
                    backgroundColor: variants[i].color,
                    radius: 8,
                  ),
                  labelStyle: TextStyle(
                    color: selected ? AppColors.cream : AppColors.cocoa,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                  selectedColor: AppColors.cocoa,
                  backgroundColor: AppColors.cream,
                  side: const BorderSide(color: AppColors.sand),
                  onSelected: (_) => setState(() => selectedVariant = i),
                );
              }),
            ),
            const Divider(height: 26, color: AppColors.sand),

            Row(
              children: [
                const Expanded(
                  child: Text('Jumlah produk',
                      style: TextStyle(color: AppColors.cocoa)),
                ),
                IconButton(
                  onPressed: decreaseQuantity,
                  color: AppColors.cocoa,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    '$quantity',
                    key: ValueKey(quantity),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepBrown,
                        ),
                  ),
                ),
                IconButton(
                  onPressed: increaseQuantity,
                  color: AppColors.terracotta,
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total harga',
                    style: TextStyle(color: AppColors.cocoa)),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: Text(
                    formatRupiah(totalPrice),
                    key: ValueKey(totalPrice),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.terracotta,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: AppColors.cream,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: addToCart,
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Tambah ke Keranjang'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}