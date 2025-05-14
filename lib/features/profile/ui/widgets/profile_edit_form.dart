import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import 'package:delivio_delivery_man/core/helpers/regex.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/core/widgets/app_text_field.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:delivio_delivery_man/features/profile/ui/widgets/password_edit.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';

class ProfileEditForm extends StatefulWidget {
  const ProfileEditForm({super.key});

  @override
  State<ProfileEditForm> createState() => _ProfileEditFormState();
}

class _ProfileEditFormState extends State<ProfileEditForm> {
  bool isEditingName = false;
  bool isEditingEmail = false;
  bool isEditingPhone = false;
  bool isEditingPassword = false;
  bool _isInitialLoad = true;

  @override
  void initState() {
    super.initState();
    // Load user profile when the widget is initialized, but only once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isInitialLoad) {
        context.read<ProfileCubit>().loadUserProfile();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileCubit = context.read<ProfileCubit>();

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is Success && state.data != null) {
          setState(() {
            isEditingName = false;
            isEditingEmail = false;
            isEditingPhone = false;
          });
        } else if (state is Error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              duration: const Duration(seconds: 3),
              action: state.error.contains("Session expired")
                  ? SnackBarAction(
                      label: 'Login',
                      onPressed: () {
                        // Navigate to login screen
                        // Navigator.of(context).pushReplacementNamed('/login');
                      },
                    )
                  : null,
            ),
          );
        }

        // Ensure the initial load is only done once
        _isInitialLoad = false;
      },
      builder: (context, state) {
        // Show loading indicator only on initial load
        if (state is Loading && _isInitialLoad) {
          return const Center(child: CircularProgressIndicator());
        }

        return Form(
          key: profileCubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Full name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Full name", style: TextStyles.emailPassword),
                    GestureDetector(
                      onTap: () =>
                          setState(() => isEditingName = !isEditingName),
                      child: const Icon(Icons.edit,
                          size: 18, color: ColorsManager.gray),
                    ),
                  ],
                ),
              ),
              verticalSpace(7),
              AppTextFormField(
                controller: profileCubit.fullNameController,
                enabled: isEditingName,
                colorEnabledBorder: ColorsManager.white,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? S.of(context).remplir_champs : null,
              ),
              if (isEditingName) ...[
                verticalSpace(8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (profileCubit.formKey.currentState!.validate()) {
                              profileCubit.updateUsername(
                                  profileCubit.fullNameController.text.trim());
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorsManager.primaryColor,
                          ),
                          child: const Text(
                            'Save Name',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              verticalSpace(16),
            ],
          ),
        );
      },
    );
  }
}
