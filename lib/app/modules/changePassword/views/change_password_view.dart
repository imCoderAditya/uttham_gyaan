import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:uttham_gyaan/app/core/config/theme/app_text_styles.dart';
import '../controllers/change_password_controller.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GetBuilder<ChangePasswordController>(
      init: ChangePasswordController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeaderSection(Get.context!),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 32.h),
                        _buildTitleSection(context),
                        SizedBox(height: 32.h),
                        _buildPasswordFields(context),
                        SizedBox(height: 24.h),
                        _buildPasswordRequirements(context),
                        SizedBox(height: 32.h),
                        _buildChangePasswordButton(context),
                        SizedBox(height: 32.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: 240.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors:
              isDark
                  ? [
                    colorScheme.primary.withOpacity(0.8),
                    colorScheme.secondary.withOpacity(0.6),
                  ]
                  : [colorScheme.primary, colorScheme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32.r),
          bottomRight: Radius.circular(32.r),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withOpacity(0.3),
            blurRadius: 20.r,
            offset: Offset(0, 10.h),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background decorative circles
          Positioned(
            top: -50.h,
            right: -50.w,
            child: Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            top: 50.h,
            left: -30.w,
            child: Container(
              width: 80.w,
              height: 80.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),

          // Back button and content
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'change_password'.tr,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headlineMedium().copyWith(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 48.w), // Balance for back button
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 80.w,
                          height: 80.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.2),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2.w,
                            ),
                          ),
                          child: Icon(
                            Icons.lock_outline,
                            size: 40.sp,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'secure_your_account'.tr,
                          style: AppTextStyles.body().copyWith(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'update_password'.tr,
          style: AppTextStyles.headlineLarge().copyWith(
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'create_strong_password'.tr,
          style: AppTextStyles.body().copyWith(
            fontSize: 16.sp,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordFields(BuildContext context) {
    return Column(
      children: [
        Obx(
          () => _buildPasswordField(
            controller: controller.currentPasswordController,
            label: 'current_password'.tr,
            hintText: 'enter_current_password'.tr,
            isVisible: controller.isCurrentPasswordVisible.value,
            onToggleVisibility: controller.toggleCurrentPasswordVisibility,
            validator: controller.validateCurrentPassword,
          ),
        ),
        SizedBox(height: 20.h),
        Obx(
          () => Column(
            children: [
              _buildPasswordField(
                controller: controller.newPasswordController,
                label: 'new_password'.tr,
                hintText: 'enter_new_password'.tr,
                isVisible: controller.isNewPasswordVisible.value,
                onToggleVisibility: controller.toggleNewPasswordVisibility,
                validator: controller.validateNewPassword,
                onChanged: (value) {},
              ),
              SizedBox(height: 8.h),
              _buildPasswordStrengthIndicator(),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Obx(
          () => _buildPasswordField(
            controller: controller.confirmPasswordController,
            label: 'confirm_password'.tr,
            hintText: 'confirm_new_password'.tr,
            isVisible: controller.isConfirmPasswordVisible.value,
            onToggleVisibility: controller.toggleConfirmPasswordVisibility,
            validator: controller.validateConfirmPassword,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required bool isVisible,
    required VoidCallback onToggleVisibility,
    required String? Function(String?) validator,
    Function(String)? onChanged,
  }) {
    final theme = Get.theme;
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.1),
          width: 1.w,
        ),
        boxShadow: [
          BoxShadow(
            color:
                isDark
                    ? Colors.black.withOpacity(0.2)
                    : colorScheme.shadow.withOpacity(0.05),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: !isVisible,
        onChanged: onChanged,
        style: AppTextStyles.body().copyWith(
          fontSize: 16.sp,
          color: colorScheme.onSurface,
        ),
        decoration: InputDecoration(
          labelText: label,
          hintText: hintText,
          prefixIcon: Icon(
            Icons.lock_outline,
            color: colorScheme.onSurfaceVariant,
            size: 22.sp,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              isVisible
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: colorScheme.onSurfaceVariant,
            ),
            onPressed: onToggleVisibility,
          ),
          labelStyle: AppTextStyles.body().copyWith(
            fontSize: 14.sp,
            color: colorScheme.onSurfaceVariant,
          ),
          hintStyle: AppTextStyles.body().copyWith(
            fontSize: 14.sp,
            color: colorScheme.onSurfaceVariant.withOpacity(0.6),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: colorScheme.primary, width: 2.w),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: colorScheme.error, width: 1.w),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          filled: true,
          fillColor: Colors.transparent,
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildPasswordStrengthIndicator() {
    return Obx(() {
      controller.isLoading.value;
      final password = controller.newPasswordController.text;
      final strength = controller.getPasswordStrength(password);
      final color = controller.getPasswordStrengthColor(password);

      if (password.isEmpty) return SizedBox();

      return Row(
        children: [
          Text(
            '${'password_strength'.tr}: ',
            style: AppTextStyles.body().copyWith(
              fontSize: 12.sp,
              color: Get.theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            strength,
            style: AppTextStyles.body().copyWith(
              fontSize: 12.sp,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: LinearProgressIndicator(
              value:
                  strength == 'Weak'
                      ? 0.3
                      : strength == 'Medium'
                      ? 0.6
                      : 1.0,
              backgroundColor: color.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildPasswordRequirements(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.1),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 18.sp, color: colorScheme.primary),
              SizedBox(width: 8.w),
              Text(
                'password_requirements'.tr,
                style: AppTextStyles.body().copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildRequirementItem('minimum_8_characters'.tr),
          _buildRequirementItem('one_uppercase_letter'.tr),
          _buildRequirementItem('one_lowercase_letter'.tr),
          _buildRequirementItem('one_number'.tr),
          _buildRequirementItem('different_from_current'.tr),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
    final colorScheme = Get.theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        children: [
          Container(
            width: 4.w,
            height: 4.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body().copyWith(
                fontSize: 12.sp,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangePasswordButton(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Obx(
      () => AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 56.h,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors:
                controller.isLoading.value
                    ? [
                      colorScheme.primary.withOpacity(0.7),
                      colorScheme.secondary.withOpacity(0.7),
                    ]
                    : [colorScheme.primary, colorScheme.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow:
              controller.isLoading.value
                  ? []
                  : [
                    BoxShadow(
                      color: colorScheme.primary.withOpacity(0.4),
                      blurRadius: 15.r,
                      offset: Offset(0, 8.h),
                    ),
                  ],
        ),
        child: ElevatedButton(
          onPressed:
              controller.isLoading.value ? null : controller.changePassword,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child:
              controller.isLoading.value
                  ? SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  )
                  : Text(
                    'change_password'.tr,
                    style: AppTextStyles.body().copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
        ),
      ),
    );
  }
}
