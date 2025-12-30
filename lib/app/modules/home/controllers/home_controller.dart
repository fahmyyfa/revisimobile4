import 'package:get/get.dart';

class HomeController extends GetxController {
  final products = <Map<String, dynamic>>[
    {
      'id': 'tb_1',
      'name': 'Terang Bulan Coklat Keju',
      'price': 25000,
      'image': 'https://images.unsplash.com/photo-1617196037303-b0a3c8c8cfa7',
    },
    {
      'id': 'tb_2',
      'name': 'Terang Bulan Matcha',
      'price': 28000,
      // ❗ SENGAJA null → nanti ditangani UI
      'image': null,
    },
  ];
}
