import 'package:permission_handler/permission_handler.dart';

class StoragePermissionHandler {
  static Future<bool> requestPermission() async {
    final status = await Permission.storage.request();
    return status.isGranted;
  }
}
