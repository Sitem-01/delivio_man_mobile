import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/core/widgets/app_text_field.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordEditWidget extends StatelessWidget {
  PasswordEditWidget({super.key});

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is PasswordUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("success")),
            );
            Navigator.pop(context);
          }
          if (state is PasswordUpdateError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Current Password
                  Text("current password", 
                      style: TextStyles.emailPassword),
                  verticalSpace(7),
                  AppTextFormField(
                    controller: _currentPasswordController,
                    
                    validator: (value) => value!.isEmpty 
                        ? S.of(context).remplir_champs 
                        : null,
                  ),
                  verticalSpace(16),

                  // New Password
                  Text("new password", 
                      style: TextStyles.emailPassword),
                  verticalSpace(7),
                  AppTextFormField(
                    controller: _newPasswordController,
                    /* obscureText: true, */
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
                  Text("password confirmation", 
                      style: TextStyles.emailPassword),
                  verticalSpace(7),
                  AppTextFormField(
                    controller: _confirmPasswordController,
                    /* obscureText: true, */
                    validator: (value) {
                      if (value != _newPasswordController.text) {
                        return "password unmatched";
                      }
                      return null;
                    },
                  ),
                  verticalSpace(30),

                  // Update Button
                  AppMainButton(
                    buttonText: "update password",
                    onPressed: () {
                      /* if (Form.of(context).validate()) {
                        context.read<ProfileCubit>().updatePassword(
                          _currentPasswordController.text,
                          _newPasswordController.text,
                        );
                      } */
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}