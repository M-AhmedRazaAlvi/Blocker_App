import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pblocker/module/profile/profile_view/edit_profile_view.dart';

import '../../setting/controller/setting_cont.dart';
import '../../subscribe manage/view/subscribe_manage_view.dart';

class ProfileController extends GetxController {
  final cont = Get.put(SettingCont());
  final ImagePicker _picker = ImagePicker();

  /// --- Profile Data
  RxString name = 'Musa Khan'.obs;
  RxString email = 'musakhan@gmail.com'.obs;
  RxString plan = 'Premium'.obs;

  /// --- UI Controls
  RxString imagePath = ''.obs;
  RxBool showMenu = false.obs;
  RxBool isPasswordHidden = true.obs;

  final TextEditingController passwordController = TextEditingController(text: '********');

  /// --- Options List
  late final List<ProfileOption> options;

  @override
  void onInit() {
    super.onInit();
    options = [
      ProfileOption(
        title: 'Edit Profile',
        icon: Icons.arrow_forward_ios_rounded,
        onTap: () => Get.to(() => EditProfileView()),
      ),
      ProfileOption(
        title: 'Subscription management',
        icon: Icons.arrow_forward_ios_rounded,
        onTap: () => Get.to(() => SubscribeManageView()),
      ),
      ProfileOption(title: 'Log out', color: Colors.red, underline: true, onTap: cont.logout),
    ];
  }

  /// --- Pick Image
  Future<void> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) imagePath.value = pickedFile.path;
    showMenu.value = false;
  }

  /// --- Remove Image
  void removeImage() {
    imagePath.value = '';
    showMenu.value = false;
  }

  /// --- Toggle Password Visibility
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  /// --- Change Password Dummy Action
  void changePassword() {
    //Get.snackbar('Success', 'Password changed successfully', snackPosition: SnackPosition.BOTTOM);
  }
}

class ProfileOption {
  final String title;
  final IconData? icon;
  final Color? color;
  final bool underline;
  final VoidCallback onTap;

  ProfileOption({required this.title, this.icon, this.color, this.underline = false, required this.onTap});
}
