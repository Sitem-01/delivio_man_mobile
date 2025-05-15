

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../model/notification_response.dart';

class NotificationRepo {
  ApiService _apiService  ;

  NotificationRepo(this._apiService);
  // This class will handle the logic for fetching notifications from the API
  // and storing them in the local database if needed.
  // You can add methods to fetch notifications, mark them as read, etc.
  // For example:
  Future<ApiResult<NotificationResponse>> fetchNotifications() async {
    try {
      final response = await _apiService.getNotification();
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }

  }

  Future<ApiResult<NotificationResponse>> markAsRead(int notificationId) async {
    try {
      final response = await _apiService.markedAsRead(notificationId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

// Add more methods as needed for your app's functionality


}


// This class will handle the logic for fetching notifications from the API
// and storing them in the local database if needed.