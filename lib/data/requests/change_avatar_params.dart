import 'package:image_picker/image_picker.dart';

class ChangeAvatarParams {
  final String userId;
  final XFile file;

  ChangeAvatarParams({
    required this.userId,
    required this.file,
  });
}
