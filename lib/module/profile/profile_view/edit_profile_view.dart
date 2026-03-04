import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';

import '../../../components/app_textfield.dart';
import '../../../constant/app_image.dart';
import '../controller/profile_cont.dart';

class EditProfileView extends StatelessWidget {
  EditProfileView({super.key});

  final controller = Get.find<ProfileController>(); // use existing instance

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(centerTitle: false, text: 'Edit Profile'),
      body: Padding(
        padding: AppSpacing.globalPadding,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Obx(
                () => Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    /// Profile image
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.transparent,
                      backgroundImage: controller.imagePath.value.isNotEmpty
                          ? FileImage(File(controller.imagePath.value))
                          : Image.asset(AppImage.profileImage, width: 55.0.w, height: 55.0.h, fit: BoxFit.cover).image,
                    ),

                    /// ✏️ Edit button
                    Positioned(
                      bottom: -5,
                      child: GestureDetector(
                        onTap: () => controller.showMenu.value = !controller.showMenu.value,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade400,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.edit, color: Colors.white, size: 16),
                        ),
                      ),
                    ),

                    /// Popup Card
                    if (controller.showMenu.value)
                      Positioned(
                        left: 70,
                        top: 40,
                        child: Material(
                          color: Colors.transparent,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: controller.pickImage,
                                  child: const Text(
                                    'Change photo',
                                    style: TextStyle(color: Colors.black87, fontSize: 15),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                GestureDetector(
                                  onTap: controller.removeImage,
                                  child: const Text('Remove', style: TextStyle(color: Colors.black54, fontSize: 15)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              AppSpacing.height20,
              Column(
                children: [
                  AppTextfield(
                    borderRadius: BorderRadius.circular(AppDecoration.radius27),
                    labelText: 'Name',
                    hintText: 'Musa Khan',
                  ),
                  AppSpacing.height10,
                  AppTextfield(
                    labelText: 'Email',
                    hintText: 'MusaKhan@gamil.com',
                    borderRadius: BorderRadius.circular(AppDecoration.radius27),
                  ),

                  AppSpacing.height10,
                  AppTextfield(
                    isPasswordField: true,
                    labelText: 'Password',
                    hintText: '**************',

                    borderRadius: BorderRadius.circular(AppDecoration.radius27),
                  ),
                ],
              ),
              AppSpacing.height100,
              Align(
                alignment: Alignment.bottomCenter,
                child: AppButton(
                  text: 'Change Password',
                  onTap: controller.changePassword,
                  borderRadius: AppDecoration.radius23,
                  gradient: AppColor.primaryGradient,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
