import 'package:get/get.dart';

class VerifyaccountCont extends GetxController {
  RxInt selectedIndex = 0.obs;

  final account = const [
    {'title': 'My email address', 'subtitle': 'Verify with your email'},
    {'title': 'Phone Number', 'subtitle': 'Verify with your phone number'},
  ];

  void selectAccount(int index) {
    selectedIndex.value = index;
  }
}
