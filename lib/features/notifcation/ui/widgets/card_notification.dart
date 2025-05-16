
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../logic/notification_counter.dart';
import '../../logic/notification_cubit.dart';
import '../../logic/notification_state.dart';

class CardNotification extends StatelessWidget {
  final String title;
  final String subtitle;
  final DateTime dateTime;
  final Color backgroundColor;
  String? status;
  final String imageUrl;
  final int notificationId;

  get onPressed => null; // Optional image URL
  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final isToday = now.day == dateTime.day &&
        now.month == dateTime.month &&
        now.year == dateTime.year;

    final time =
        "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";

    if (isToday) {
      return "Aujourd'hui\n           $time";
    }

    final date =
        "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
    return "$date\n            $time";
  }

  CardNotification(
      {Key? key,
        required this.title,
        required this.subtitle,
        required this.backgroundColor,
        required this.dateTime,
        required this.imageUrl,
        required this.notificationId,
        this.status})
      : super(key: key);

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<NotificationCubit, NotificationState>(
      builder: (context, state) {
        return Padding(
          padding:  EdgeInsets.symmetric(vertical: 4 , horizontal: 10.w),
          child: InkWell(
            onTap: () {
              if (status == "unread") {
                context
                    .read<NotificationCubit>()
                    .emitStateAsRead(notificationId);
                if (state is Success) {
                  context
                      .read<NotificationCounterCubit>()
                      .decrementNotifications();
                  context.read<NotificationCubit>().fetchNotifications();
                }
              }
            },
            child: Container(
                padding: const EdgeInsets.only(
                    top: 10, bottom: 20, left: 20, right: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: status == "read"
                      ? ColorsManager.white
                      : ColorsManager
                      .cardNotificationColor, // Change color based on read status
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(_formatDateTime(dateTime),
                          style: TextStyles.timeNotification),
                    ),
                    Row(
                      children: [

                        horizontalSpace(25),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title, style: TextStyles.titleNotification),
                              verticalSpace(4),
                              Text(subtitle,
                                  style: TextStyles.subtitleNotification),
                            ],
                          ),

                        ),


                      ],
                    ),
                      Align(
                          alignment: Alignment.centerRight,
                          child:
                      InkWell(child: Image.asset(PathImages.pathDelete , width: 20,height: 20,)  ))
                  ],

                )

            ),

          ),
        );
      },
    );
  }
}