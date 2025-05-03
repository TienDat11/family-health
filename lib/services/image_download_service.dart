import 'dart:io';
import 'dart:typed_data';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';

class ImageDownloadService {
  /// Gọi API, convert hex => PNG, và lưu ảnh
  Future<bool> saveHexImageToGallery(
    String hexStringRaw, {
    String fileName = "qr_downloaded.png",
  }) async {
    LogUtils.methodIn();
    try {
      // 2. Chuẩn hóa chuỗi hex
      final hexString = hexStringRaw.replaceAll(RegExp(r'[^0-9a-fA-F]'), '');
      LogUtils.d("hexString:::: $hexString");
      // 3. Convert hex => bytes
      final bytes = _hexToBytes(hexString);
      LogUtils.d("bytes:::: $bytes");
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

      // 5. Lưu vào gallery
      final result = await ImageGallerySaver.saveImage(
        bytes,
        name: fileName,
      );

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
