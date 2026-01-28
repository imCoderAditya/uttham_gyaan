import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart'
    show GetxController;
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/route_manager.dart';

import 'package:uttham_gyaan/app/data/baseclient/base_client.dart';
import 'package:uttham_gyaan/app/data/endpoint/end_point.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_buttons.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_events.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_screens.dart';
import 'package:uttham_gyaan/app/services/analytics/analytics_service.dart';
import 'package:uttham_gyaan/app/services/storage/local_storage_service.dart';
import 'package:uttham_gyaan/components/Snack_bar_view.dart';

class ChangePasswordController extends GetxController {
  final userId = LocalStorageService.getUserId();
  // Text controllers
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Observable variables for password visibility
  final isCurrentPasswordVisible = false.obs;
  final isNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final isLoading = false.obs;

  // Form key for validation
  final formKey = GlobalKey<FormState>();

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Toggle password visibility methods
  void toggleCurrentPasswordVisibility() {
    isCurrentPasswordVisible.value = !isCurrentPasswordVisible.value;
  }

  void toggleNewPasswordVisibility() {
    isNewPasswordVisible.value = !isNewPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  // Password validation
  String? validateCurrentPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'enter_current_password'.tr;
    }
    return null;
  }

  String? validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'enter_new_password'.tr;
    }
    if (value.length < 6) {
      return 'password_min_length'.tr;
    }
    if (value == currentPasswordController.text) {
      return 'new_password_different'.tr;
    }
    // Check for at least one uppercase, one lowercase, one digit
    if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)').hasMatch(value)) {
      return 'password_strength_requirement'.tr;
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'confirm_new_password'.tr;
    }
    if (value != newPasswordController.text) {
      return 'passwords_not_match'.tr;
    }
    return null;
  }

  // Get password strength
  String getPasswordStrength(String password) {
    if (password.isEmpty) return '';

    int score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[a-z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) score++;

    switch (score) {
      case 0:
      case 1:
        return 'weak'.tr;
      case 2:
      case 3:
        return 'medium'.tr;
      case 4:
      case 5:
        return 'strong'.tr;
      default:
        return '';
    }
  }

  Color getPasswordStrengthColor(String password) {
    String strength = getPasswordStrength(password);
    switch (strength) {
      case 'Weak':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      case 'Strong':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // Change password API call
  Future<void> changePassword() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    AnalyticsService.instance.logEvent(AnalyticsButtons.changePassword);

    try {
      isLoading.value = true;

      final response = await BaseClient.post(
        api: EndPoint.chnagePassword,
        formData: FormData.fromMap({
          "UserID": userId,
          "OldPassword": currentPasswordController.text.trim(),
          "NewPassword": newPasswordController.text.trim(),
        }),
      );
      if (response != null && response.statusCode == 201) {
        Get.back();
        Get.back();
        SnackBarView.showSuccess(message: response?.data["message"] ?? "");
        _clearFields();
        AnalyticsService.instance.logEvent(
          AnalyticsEvents.changePasswordSuccess,
        );
      } else {
        SnackBarView.showError(message: response?.data["message"] ?? "");
      }
    } catch (e) {
      SnackBarView.showError(message: "something_went_wrong".tr);
    } finally {
      isLoading.value = false;
    }
  }

  void _clearFields() {
    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
  }

  @override
  void onInit() {
    AnalyticsService.instance.logEvent(AnalyticsScreens.changePassword);
    super.onInit();
  }
}
