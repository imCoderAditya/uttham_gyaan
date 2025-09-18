// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:uttham_gyaan/app/core/config/theme/app_text_styles.dart';
import 'package:uttham_gyaan/app/data/model/profile/profile_model.dart';
import 'package:uttham_gyaan/app/routes/app_pages.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends StatefulWidget {
  final ProfileData? profile;
  const EditProfileView({super.key, this.profile});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final controller = Get.put(EditProfileController());

  @override
  void initState() {
    controller.loadUserProfile(profile: widget.profile);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GetBuilder<EditProfileController>(
      init: EditProfileController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: colorScheme.onSurface),
              onPressed: () => Get.back(),
            ),
            title: Text(
              'edit_profile'.tr,
              style: AppTextStyles.headlineMedium().copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  _buildProfileImageSection(context),
                  SizedBox(height: 32.h),
                  _buildFormSection(context),
                  SizedBox(height: 32.h),
                  _buildUpdateButton(context),
                  SizedBox(height: 10.h),
                  _buildUpdateButton(
                    context,
                    onPressed: () {
                      Get.toNamed(Routes.CHANGE_PASSWORD);
                    },
                    title: "change_password".tr,
                  ),

                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileImageSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Stack(
          children: [
            Obx(
              () => Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.surface,
                  border: Border.all(
                    color: colorScheme.outline.withOpacity(0.2),
                    width: 2.w,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withOpacity(0.1),
                      blurRadius: 20.r,
                      offset: Offset(0, 10.h),
                    ),
                  ],
                ),
                child: ClipOval(
                  child:
                      controller.selectedImage.value != null
                          ? Image.file(
                            controller.selectedImage.value!,
                            fit: BoxFit.cover,
                            width: 120.w,
                            height: 120.h,
                          )
                          : controller.currentImageUrl.value.isNotEmpty
                          ? Image.network(
                            controller.currentImageUrl.value,
                            fit: BoxFit.cover,
                            width: 120.w,
                            height: 120.h,
                            errorBuilder: (context, error, stackTrace) {
                              return _buildDefaultAvatar(colorScheme);
                            },
                          )
                          : _buildDefaultAvatar(colorScheme),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: controller.showImageSourceDialog,
                child: Container(
                  width: 36.w,
                  height: 36.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colorScheme.primary,
                    border: Border.all(color: colorScheme.surface, width: 3.w),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.primary.withOpacity(0.3),
                        blurRadius: 8.r,
                        offset: Offset(0, 4.h),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 18.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Text(
          'change_profile_photo'.tr,
          style: AppTextStyles.body().copyWith(
            fontSize: 14.sp,
            color: colorScheme.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDefaultAvatar(ColorScheme colorScheme) {
    return Container(
      width: 120.w,
      height: 120.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withOpacity(0.1),
            colorScheme.secondary.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(Icons.person, size: 50.sp, color: colorScheme.primary),
    );
  }

  Widget _buildFormSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'personal_information'.tr,
          style: AppTextStyles.headlineMedium().copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 20.h),
        _buildTextField(
          controller: controller.fullNameController,
          label: 'full_name'.tr,
          hintText: 'enter_full_name'.tr,
          prefixIcon: Icons.person_outline,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 20.h),
        _buildTextField(
          controller: controller.emailController,
          label: 'email'.tr,
          hintText: 'enter_email'.tr,
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 20.h),
        _buildTextField(
          controller: controller.phoneController,
          label: 'phone_number'.tr,
          hintText: 'enter_phone_number'.tr,
          prefixIcon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
          maxLength: 10,
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required IconData prefixIcon,
    TextInputType? keyboardType,
    int? maxLength,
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
        keyboardType: keyboardType,
        maxLength: maxLength,
        style: AppTextStyles.body().copyWith(
          fontSize: 16.sp,
          color: colorScheme.onSurface,
        ),
        decoration: InputDecoration(
          counterText: maxLength != null ? '' : null,
          labelText: label,
          hintText: hintText,
          prefixIcon: Icon(
            prefixIcon,
            color: colorScheme.onSurfaceVariant,
            size: 22.sp,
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
      ),
    );
  }

  Widget _buildUpdateButton(
    BuildContext context, {
    String? title,
    void Function()? onPressed,
  }) {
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
              onPressed ??
              (controller.isLoading.value ? null : controller.updateProfile),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child:
              (title?.isEmpty ?? true) && controller.isLoading.value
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
                    title ??
                        ""
                                'update_profile'
                            .tr,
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
