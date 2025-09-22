import 'package:awesome_notifications/awesome_notifications.dart';

class NotificationService {
  static Future<void> initilizeNotification() async {
    await AwesomeNotifications().initialize(
        null,
        [
          NotificationChannel(
            channelGroupKey: "queue",
            channelKey: "basic_channel",
            channelName: "Queue turn",
            channelDescription: "This is the queue channel",
            playSound: true,
          )
        ],
        channelGroups: [
          NotificationChannelGroup(
              channelGroupKey: "queue", channelGroupName: "Queue")
        ],
        debug: true);
    await AwesomeNotifications().isNotificationAllowed().then((value) async {
      if (!value) {
        await AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });
  }
}
