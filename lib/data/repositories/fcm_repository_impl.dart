import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:glasses/domain/repositories/fcm_repository.dart';

class FcmRepositoryImpl extends FcmRepository {
  @override
  Future<String?> getFcmToken() async {
    return await FirebaseMessaging.instance.getToken();
  }
}
