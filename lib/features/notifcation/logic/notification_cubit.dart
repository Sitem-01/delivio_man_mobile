
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/notification_repo.dart';
import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationRepo _notificationRepo;
  NotificationCubit( this._notificationRepo) : super(NotificationState.initial());

  void fetchNotifications() async {
    emit(const NotificationState.loading());

    final result = await _notificationRepo.fetchNotifications();

    result.when(
      success: (data) {
        final isEmpty = data.meta.message.toLowerCase().contains("no notifications found");
        emit(NotificationState.success(data, isEmpty: isEmpty));
      },
      failure: (error) => emit(NotificationState.error(error: error)),
    );
  }
  void emitStateAsRead( int notificationId) async {
    emit(const NotificationState.loading());

    final result = await _notificationRepo.markAsRead(notificationId);

    result.when(
      success: (data) {

        emit(NotificationState.success(data, isEmpty: false));
      },
      failure: (error) => emit(NotificationState.error(error: error)),
    );
  }


}