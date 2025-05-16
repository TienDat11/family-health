import 'dart:io';
import 'dart:typed_data';
import 'package:gal/gal.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';

class ImageDownloadService {
  /// Gọi API, convert hex => PNG, và lưu ảnh
  Future<bool> saveHexImageToGallery(
    Uint8List hexStringRaw, {
    String fileName = "qr_downloaded.png",
  }) async {
    LogUtils.methodIn();
    try {
      // 4. Xin quyền (Android)
      if (Platform.isAndroid) {
        final status = await Permission.storage.request();
        if (!status.isGranted) {
          throw Exception("Storage permission denied");
        }
      }

      // 5. Lưu ảnh vào thư mục app
      // final dir = await getApplicationDocumentsDirectory();
      // final file = File("${dir.path}/$fileName");
      // await file.writeAsBytes(bytes);

      await Gal.putImageBytes(hexStringRaw, album: 'FH Album', name: fileName);

      return true;
    } catch (e) {
      LogUtils.e("Lỗi khi lưu ảnh: $e");
      return false;
    }
  }

  /// Convert hex string sang Uint8List
  Uint8List _hexToBytes(String hex) {
    final cleaned = hex.replaceAll(' ', '');
    return Uint8List.fromList(List.generate(
      cleaned.length ~/ 2,
      (i) => int.parse(cleaned.substring(i * 2, i * 2 + 2), radix: 16),
    ));
  }
}
