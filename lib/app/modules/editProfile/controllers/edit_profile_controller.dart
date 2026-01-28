// ignore_for_file: depend_on_referenced_packages

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uttham_gyaan/app/data/baseclient/base_client.dart';
import 'package:uttham_gyaan/app/data/endpoint/end_point.dart';
import 'package:uttham_gyaan/app/data/model/profile/profile_model.dart';
import 'package:uttham_gyaan/app/modules/profile/controllers/profile_controller.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_screens.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_service.dart';
import 'package:uttham_gyaan/app/services/storage/local_storage_service.dart';
import 'package:uttham_gyaan/components/Snack_bar_view.dart';
import 'package:path/path.dart' as path;

class EditProfileController extends GetxController {
  final profilecontroller =
      Get.isRegistered()
          ? Get.find<ProfileController>()
          : Get.put(ProfileController());
  // Text controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final userId = LocalStorageService.getUserId();
  // Observable variables
  final isLoading = false.obs;
  final selectedImage = Rx<File?>(null);
  final currentImageUrl = ''.obs;

  // Image picker instance
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();

    loadUserProfile();
    AnalyticsService.instance.logEvent(AnalyticsScreens.certificate);
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  // Load existing user profile data
  void loadUserProfile({ProfileData? profile}) async {
    // For demo purposes, setting dummy data
    fullNameController.text = profile?.fullName ?? "";
    emailController.text = profile?.email ?? "";
    phoneController.text = profile?.phone ?? "";
    currentImageUrl.value = profile?.imagepath ?? ""; // Placeholder image
  }

  // Pick image from gallery or camera
  Future<void> pickImage({required ImageSource source}) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxHeight: 500,
        maxWidth: 500,
      );

      if (image != null) {
        selectedImage.value = File(image.path);
      }
    } catch (e) {
      SnackBarView.showError(message: 'Failed to pick image: $e');
    }
  }

  // Show image source selection dialog
  void showImageSourceDialog() {
    Get.dialog(
      AlertDialog(
        title: Text('Select Image Source'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Camera'),
              onTap: () {
                Get.back();
                pickImage(source: ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Gallery'),
              onTap: () {
                Get.back();
                pickImage(source: ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Validate form data
  bool validateForm() {
    // ✅ Step 2: Full Name Validation
    if (fullNameController.text.trim().isEmpty) {
      SnackBarView.showError(message: "error_full_name".tr);
      return false;
    }

    // ✅ Step 3: Email Validation
    if (emailController.text.trim().isEmpty) {
      SnackBarView.showError(message: 'error_email'.tr);
      return false;
    }

    if (!GetUtils.isEmail(emailController.text.trim())) {
      SnackBarView.showError(message: 'error_email_invalid'.tr);
      return false;
    }

    // ✅ Step 4: Phone Number Validation
    if (phoneController.text.trim().isEmpty) {
      SnackBarView.showError(message: 'error_phone'.tr);
      return false;
    }

    if (phoneController.text.trim().length != 10) {
      SnackBarView.showError(
        message: 'error_phone_invalid'.tr, // 10 अंकों का वैध फोन नंबर भरें
      );
      return false;
    }

    // ✅ All validations passed
    return true;
  }

  // Update user profile
  Future<void> updateProfile() async {
    if (!validateForm()) return;

    try {
      isLoading.value = true;
      FormData formData = FormData.fromMap({
        "UserID": userId,
        "FullName": fullNameController.text,
        "Email": emailController.text,
        "Phone": phoneController.text,
        if (selectedImage.value != null)
          "file": await MultipartFile.fromFile(
            selectedImage.value!.path,
            filename: path.basename(selectedImage.value!.path),
          ),
      });
      var res = await BaseClient.post(
        api: EndPoint.userUpdate,
        formData: formData,
      );
      if (res.statusCode == 201) {
        SnackBarView.showSuccess(message: res.data["message"] ?? "");
        await profilecontroller.fetchProfile();
        Get.back(); // Go back to previous screen
      } else {
        debugPrint("${res.data}");
      }
    } catch (e) {
      SnackBarView.showError(message: 'Failed to update profile: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
