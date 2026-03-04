import 'package:get/get.dart';
import 'package:phone_input/phone_input_package.dart';

class ChooseAccountCont extends GetxController {
  RxInt selectedAccount = (-1).obs;
  PhoneController phoneCont = PhoneController(
    const PhoneNumber(isoCode: IsoCode.US, nsn: ""),
  );
  void selectAccount(int account) {
    selectedAccount.value = account;
  }
}
