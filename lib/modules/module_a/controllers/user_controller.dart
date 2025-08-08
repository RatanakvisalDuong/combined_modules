import 'package:combined_modules/modules/module_a/screens/home_page.dart';
import 'package:get/get.dart';

class UserController {
  RxnString email = RxnString();
  RxnString name = RxnString();

  void clear() {
    email.value = null;
    name.value = null;
    Get.offAll(() => HomePage());
  }
}