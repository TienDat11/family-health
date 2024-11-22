import 'package:glasses/shared/utils/log_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class OpenAppUtils {
  static Future<void> openUrl({required String url}) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      LogUtils.e("Could not launch $url");
    }
  }
}
