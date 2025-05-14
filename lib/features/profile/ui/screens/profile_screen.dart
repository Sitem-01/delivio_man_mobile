import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/widgets/app_bottom_navbar.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:delivio_delivery_man/features/profile/ui/widgets/header_container.dart';
import 'package:delivio_delivery_man/features/profile/ui/widgets/profile_edit_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNavigation(selectedIndexOverride: 0),
      backgroundColor: ColorsManager.backgroundColorSignupScreen,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              MainHeaderContainer(
                onBackPressed: () => context.pop(),
                onProfileTap: () => context.pop(),
              ),
              verticalSpace(30.h),
              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: BlocBuilder<ProfileCubit, ProfileState>(
                      builder: (context, state) {
                        if (state is Loading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is Success) {
                          return const ProfileEditForm();
                        } else if (state is Error) {
                          return Center(child: Text('Erreur: ${state.error}'));
                        } else {
                          return const SizedBox(); // ou un message par défaut
                        }
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
