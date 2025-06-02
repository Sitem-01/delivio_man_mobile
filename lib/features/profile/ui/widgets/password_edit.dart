import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_bottom_navbar.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/core/widgets/app_text_field.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:delivio_delivery_man/features/profile/ui/widgets/header_container.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/loading_widget.dart';

class PasswordEditWidget extends StatefulWidget {
  const PasswordEditWidget({super.key});

  @override
  State<PasswordEditWidget> createState() => _PasswordEditWidgetState();
}

class _PasswordEditWidgetState extends State<PasswordEditWidget> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.backgroundColorSignupScreen,
      bottomNavigationBar: const BottomNavigation(selectedIndexOverride: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              MainHeaderContainer(
                onBackPressed: () => Navigator.pop(context),
              ),
              verticalSpace(30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: BlocConsumer<ProfileCubit, ProfileState>(
                  listener: (context, state) {
                    if (state is PasswordUpdateSuccess) {
                      context.pushNamed(Routes.editprofileScreen); 
                    }
                    if (state is PasswordUpdateError) {
                      showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content: state.apiErrorModel.meta!.message.toString() ?? "An error occurred", 
                      button: AppMainButton(
                          buttonText: "Fermer", onPressed: () => context.pop()),
                    );
                  });
                    }
                  },
                  builder: (context, state) {
                    if (state is PasswordUpdateLoading) {
                      return const Center(child: LoadingWidget());
                    }

                    return Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text("Change password",
                                style: TextStyles.profileBar),
                          ),
                          verticalSpace(15.h),
                          // Current Password
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text("current password",
                                style: TextStyles.emailPassword),
                          ),
                          verticalSpace(7),
                          AppTextFormField(
                            controller: _currentPasswordController,
                            obscureText: _obscureCurrentPassword,
                            colorEnabledBorder: ColorsManager.white,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureCurrentPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: ColorsManager.gray,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureCurrentPassword =
                                      !_obscureCurrentPassword;
                                });
                              },
                            ),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) => value!.isEmpty
                                ? S.of(context).remplir_champs
                                : null,
                          ),
                          verticalSpace(16),

                          // New Password
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text("new password",
                                style: TextStyles.emailPassword),
                          ),
                          verticalSpace(7),
                          AppTextFormField(
                            controller: _newPasswordController,
                            obscureText: _obscureNewPassword,
                            colorEnabledBorder: ColorsManager.white,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureNewPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: ColorsManager.gray,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureNewPassword = !_obscureNewPassword;
                                });
                              },
                            ),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return S.of(context).remplir_champs;
                              }
                              if (value.length < 8 ||
                                  !RegExp(r'[A-Z]').hasMatch(value) ||
                                  !RegExp(r'[0-9]').hasMatch(value) ||
                                  !RegExp(r'[!@#$%^&*]').hasMatch(value)) {
                                return S.of(context).mdp_complexite;
                              }
                              return null;
                            },
                          ),
                          verticalSpace(16),

                          // Confirm Password
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text("confirm password",
                                style: TextStyles.emailPassword),
                          ),
                          verticalSpace(7),
                          AppTextFormField(
                            controller: _confirmPasswordController,
                            obscureText: _obscureConfirmPassword,
                            colorEnabledBorder: ColorsManager.white,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: ColorsManager.gray,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword =
                                      !_obscureConfirmPassword;
                                });
                              },
                            ),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value != _newPasswordController.text) {
                                "unmatched password";
                              }
                              if (value == null || value.isEmpty) {
                                return S.of(context).remplir_champs;
                              }
                              return null;
                            },
                          ),
                          verticalSpace(30),

                          // Update Button
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: AppMainButton(
                              buttonText: "update password",
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  if (_newPasswordController.text ==
                                      _confirmPasswordController.text) {
                                    context.read<ProfileCubit>().updatePassword(
                                          oldPassword:
                                              _currentPasswordController.text,
                                          newPassword:
                                              _newPasswordController.text,
                                        );
                                  }
                                }
                              },
                            ),
                          ),
                          verticalSpace(20),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
