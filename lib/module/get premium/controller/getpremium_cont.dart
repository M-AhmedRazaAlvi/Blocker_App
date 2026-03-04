import 'package:get/get.dart';

class GetpremiumCont extends GetxController {
  RxInt selectedIndex = 0.obs;

  final plans = const [
    {'title': 'Annual', 'price': 'First 30 days free - Then \$999/Year'},
    {'title': 'Monthly', 'price': 'First 7 days free - Then \$99/Month'},
    {'title': 'Weekly', 'price': 'First 7 days free - Then \$99/Month'},
  ];

  void selectPlan(int index) {
    selectedIndex.value = index;
  }
}
