
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/theming/colors.dart';

import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/main_header_container.dart';
import '../../logic/notification_cubit.dart';
import '../../logic/notification_state.dart';
import '../widgets/card_notification.dart';
import 'no_nofications.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({ Key? key }) : super(key: key);

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NotificationCubit>().fetchNotifications();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.backgroundColorScreen,

      body: SingleChildScrollView(
        child: Column(
          children: [
        
            MainHeaderContainer( onBackPressed : () => context.pop(),),
        
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Notifications",
              style: TextStyles.titleDescription.copyWith(
                color: ColorsManager.primaryColorDark,
                fontSize: 16,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        
            horizontalSpace(50),
            BlocBuilder<NotificationCubit, NotificationState>(
              builder: (context, state) {
                return state.when(
                  
                  initial: () => const SizedBox(),
                  loading: () => const LoadingWidget(),
                  success: (data, isEmpty) {
                    if (isEmpty || data.data.notifications.isEmpty) {
                      return const NoNofications();
                    }
        
                    return Padding(
                      padding:  EdgeInsets.symmetric(vertical: 25.h),
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        itemCount: data.data.notifications.length,
                        itemBuilder: (context, index) {
                          return  CardNotification(
                            notificationId: data.data.notifications[index]['id'],
                            title: data.data.notifications[index]['title'].toString(),
                            status: data.data.notifications[index]['status'],
                            subtitle: data.data.notifications[index]['body'].toString(),
                            backgroundColor: ColorsManager.orderConfirmed,
                            dateTime: DateTime.parse(data.data.notifications[index]['createdAt'].toString()),
        
                            imageUrl: PathImages.pathImageOrderConfirmed,
                          );
                        },
                      ),
                    );
                  },
                  error: (error) => Center(child: Text("Erreur : $error")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}