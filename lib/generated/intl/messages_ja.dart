// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ja locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ja';

  static String m0(tel03) =>
      "登録するために、電話番号\n******${tel03} に送信されたOTPコードを入力してください。";

  static String m1(field) => "入力してください ${field}。";

  static String m3(time) => "${time} 分:";

  static String m4(numOfReviews) => "${numOfReviews} 件のレビュー";

  static String m5(numOfServices) => "${numOfServices} サービス";

  static String m6(numOfMoney) => "${numOfMoney} đ";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "alreadyHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("アカウントをお持ちですか？"),
        "birthday": MessageLookupByLibrary.simpleMessage("生年月日"),
        "changedPasswordSucceed": MessageLookupByLibrary.simpleMessage(
            "パスワードが正常に変更されました！\nサービスを利用するためにログインしてください。"),
        "chat": MessageLookupByLibrary.simpleMessage("チャット"),
        "citizenIdHint": MessageLookupByLibrary.simpleMessage(
            "市民IDカードの表と裏の画像を2枚アップロードしてください。"),
        "citizenIdImage": MessageLookupByLibrary.simpleMessage("市民ID画像"),
        "cityOfWork": MessageLookupByLibrary.simpleMessage("勤務する都市"),
        "client": MessageLookupByLibrary.simpleMessage("クライアント"),
        "collaborator": MessageLookupByLibrary.simpleMessage("協力者"),
        "confirm": MessageLookupByLibrary.simpleMessage("確認"),
        "confirmOTPCode": MessageLookupByLibrary.simpleMessage("OTPコードを確認"),
        "confirmPassword": MessageLookupByLibrary.simpleMessage("パスワードを確認"),
        "continuation": MessageLookupByLibrary.simpleMessage("続ける"),
        "currentAddress": MessageLookupByLibrary.simpleMessage("現在の住所"),
        "customerReview": MessageLookupByLibrary.simpleMessage("顧客のレビュー"),
        "description": MessageLookupByLibrary.simpleMessage("説明"),
        "didNotReceiveTheOTPCode":
            MessageLookupByLibrary.simpleMessage("OTPコードを受け取りませんでしたか？"),
        "districtOfWork": MessageLookupByLibrary.simpleMessage("勤務する区"),
        "dontHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("アカウントをお持ちではありませんか？"),
        "email": MessageLookupByLibrary.simpleMessage("メール"),
        "enterTheOTPCode": m0,
        "enterYourPhoneNumberToReceiveCode":
            MessageLookupByLibrary.simpleMessage(
                "パスワードリセットのOTPを受け取るために、登録済みの電話番号を入力してください。"),
        "errorEmpty": m1,
        "expertise": MessageLookupByLibrary.simpleMessage("専門知識"),
        "forgotPassword": MessageLookupByLibrary.simpleMessage("パスワードを忘れましたか？"),
        "forgotYourPassword":
            MessageLookupByLibrary.simpleMessage("パスワードを忘れましたか？"),
        "friday": MessageLookupByLibrary.simpleMessage("金曜日"),
        "fullName": MessageLookupByLibrary.simpleMessage("氏名"),
        "gender": MessageLookupByLibrary.simpleMessage("性別"),
        "helloWorld": MessageLookupByLibrary.simpleMessage("おはよう!"),
        "home": MessageLookupByLibrary.simpleMessage("ホーム"),
        "invalidCredentials":
            MessageLookupByLibrary.simpleMessage("ユーザー名またはパスワードが間違っています。"),
        "invalidEmail":
            MessageLookupByLibrary.simpleMessage("無効なメールです。再入力してください。"),
        "invalidPassword": MessageLookupByLibrary.simpleMessage(
            "パスワードには、大文字、数字、特殊文字を含む少なくとも 8 文字が必要です。"),
        "invalidPhone":
            MessageLookupByLibrary.simpleMessage("電話番号が無効です。再入力してください。"),
        "login": MessageLookupByLibrary.simpleMessage("ログイン"),
        "loginNow": MessageLookupByLibrary.simpleMessage("今すぐログイン"),
        "luckyDrawTitle": MessageLookupByLibrary.simpleMessage("ラッキースピン"),
        "monday": MessageLookupByLibrary.simpleMessage("月曜日"),
        "newPassword": MessageLookupByLibrary.simpleMessage("新しいパスワード"),
        "note": MessageLookupByLibrary.simpleMessage("注意:"),
        "noteOne": MessageLookupByLibrary.simpleMessage(
            "露出度の高い画像をアップロードしないでください。顔がはっきりと分かり、明るく、真面目な画像にしてください。"),
        "noteTwo": MessageLookupByLibrary.simpleMessage(
            "露出度の高い画像をアップロードしないでください。顔がはっきりと分かり、明るく、真面目な画像にしてください。"),
        "numOfMinutes": m3,
        "numOfReviews": m4,
        "numOfSelectedServices": m5,
        "onlyFrom": MessageLookupByLibrary.simpleMessage("からのみ"),
        "or": MessageLookupByLibrary.simpleMessage("または以下でログイン"),
        "orders": MessageLookupByLibrary.simpleMessage("注文"),
        "password": MessageLookupByLibrary.simpleMessage("パスワード"),
        "passwordNotMatching":
            MessageLookupByLibrary.simpleMessage("パスワードと確認用パスワードが一致しません。"),
        "personalImageWarning":
            MessageLookupByLibrary.simpleMessage("少なくとも2枚の画像を追加してください"),
        "personalImages": MessageLookupByLibrary.simpleMessage("個人の画像を追加"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("電話番号"),
        "pleaseEntering": MessageLookupByLibrary.simpleMessage("入力してください"),
        "pleaseReEnterTheNewPassword":
            MessageLookupByLibrary.simpleMessage("アカウントの新しいパスワードを再入力してください！"),
        "priceList": MessageLookupByLibrary.simpleMessage("料金表"),
        "profile": MessageLookupByLibrary.simpleMessage("プロフィール"),
        "promotion": MessageLookupByLibrary.simpleMessage("プロモーション"),
        "referralCode": MessageLookupByLibrary.simpleMessage("紹介コード（あれば）"),
        "register": MessageLookupByLibrary.simpleMessage("登録"),
        "registration": MessageLookupByLibrary.simpleMessage("登録"),
        "resendCodeNow": MessageLookupByLibrary.simpleMessage("今すぐコードを再送信！"),
        "resetPassword": MessageLookupByLibrary.simpleMessage("パスワードをリセット"),
        "saturday": MessageLookupByLibrary.simpleMessage("土曜日"),
        "savingTitle": MessageLookupByLibrary.simpleMessage("小さな貯金が大きくなる"),
        "seeMoreComments": MessageLookupByLibrary.simpleMessage("コメントをもっと見る"),
        "selected": MessageLookupByLibrary.simpleMessage("選択済み"),
        "sendYourInformation": MessageLookupByLibrary.simpleMessage("情報を送信する"),
        "serveTime": MessageLookupByLibrary.simpleMessage("サービス時間:"),
        "service": MessageLookupByLibrary.simpleMessage("サービス"),
        "services": MessageLookupByLibrary.simpleMessage("サービス"),
        "signIn": MessageLookupByLibrary.simpleMessage("ログイン"),
        "signInNow": MessageLookupByLibrary.simpleMessage("今すぐログイン！"),
        "signUpNow": MessageLookupByLibrary.simpleMessage("今すぐ登録！"),
        "succeed": MessageLookupByLibrary.simpleMessage("成功"),
        "sunday": MessageLookupByLibrary.simpleMessage("日曜日"),
        "technician": MessageLookupByLibrary.simpleMessage("技術者"),
        "thursday": MessageLookupByLibrary.simpleMessage("木曜日"),
        "tuesday": MessageLookupByLibrary.simpleMessage("火曜日"),
        "usedPhone": MessageLookupByLibrary.simpleMessage(
            "この電話番号はすでに使用されています。再入力してください。"),
        "username": MessageLookupByLibrary.simpleMessage("ユーザー名"),
        "viewAll": MessageLookupByLibrary.simpleMessage("すべて表示"),
        "vnd": m6,
        "wednesday": MessageLookupByLibrary.simpleMessage("水曜日"),
        "whoAreYou": MessageLookupByLibrary.simpleMessage("あなたは誰ですか？"),
        "wrongOTPCode": MessageLookupByLibrary.simpleMessage("間違ったOTPコード"),
        "wrongOTPCodePleaseCheckAgain": MessageLookupByLibrary.simpleMessage(
            "間違ったOTPコードを入力しました。もう一度確認してください！"),
        "yourApplicationHasBeenSubmitted": MessageLookupByLibrary.simpleMessage(
            "技術者としての申請が送信されました。申請が承認され次第、通知いたします。"),
        "yourselfDescription": MessageLookupByLibrary.simpleMessage("自己紹介")
      };
}
