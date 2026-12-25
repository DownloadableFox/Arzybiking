import 'package:media_notification_service/media_notification_service.dart';

class MediaService {
  final MediaNotificationService _mediaNotificationService =
      MediaNotificationService();

  Stream<MediaInfoWithQueue?> get mediaInfoStream => _mediaNotificationService.mediaStream;

  Stream<PositionInfo?> get positionStream => _mediaNotificationService.positionStream;

  Future<bool> get hasPermission => _mediaNotificationService.hasPermission();

  
}