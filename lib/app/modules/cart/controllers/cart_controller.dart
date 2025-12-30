import 'package:get/get.dart';
import 'package:hive/hive.dart';

class CartController extends GetxController {
  final box = Hive.box('cart');

  RxList<Map<String, dynamic>> items = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    items.assignAll(box.values.map((e) => Map<String, dynamic>.from(e)));
    super.onInit();
  }

  void addItem({required String id, required String name, required int price}) {
    final index = items.indexWhere((e) => e['id'] == id);

    if (index != -1) {
      items[index]['qty'] = (items[index]['qty'] as int) + 1;
      box.putAt(index, items[index]);
    } else {
      final item = {'id': id, 'name': name, 'price': price, 'qty': 1};
      box.add(item);
      items.add(item);
    }
  }

  void removeItem(int index) {
    box.deleteAt(index);
    items.removeAt(index);
  }

  int get total {
    int sum = 0;
    for (var item in items) {
      sum += (item['price'] as int) * (item['qty'] as int);
    }
    return sum;
  }
}
