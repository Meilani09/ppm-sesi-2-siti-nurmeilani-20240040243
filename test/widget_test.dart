import 'package:flutter_test/flutter_test.dart';
import 'package:ppm_sesi2_product_profile/main.dart';

void main() {
  testWidgets('halaman product dan profile tampil', (tester) async {
    await tester.pumpWidget(const PpmProductApp());

    expect(find.text('ProductCard'), findsNothing);
    expect(find.text('PROMO MINGGU INI'), findsOneWidget);
    expect(find.text('Wireless Headphone'), findsOneWidget);
    expect(find.text('Tambah ke Keranjang'), findsOneWidget);
  });
}
