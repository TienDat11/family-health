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

  static String m0(distance, price) =>
      "${distance}以上離れた技術者には追加料金として${price}がかかります";

  static String m1(percent) =>
      "予約注文の場合（現在の日付より3日以上前に）、合計支払いの${percent}を前払いする必要があります。";

  static String m2(tel03) =>
      "登録するために、電話番号\n******${tel03} に送信されたOTPコードを入力してください。";

  static String m3(field) => "入力してください ${field}。";

  static String m5(time) => "${time} 分:";

  static String m6(numOfReviews) => "${numOfReviews} 件のレビュー";

  static String m7(numOfServices) => "${numOfServices} サービス";

  static String m8(field) => "送信済み ${field}";

  static String m9(field) => "${field}時間前に送";

  static String m10(field) => "${field}分前に送信";

  static String m11(numOfMoney) => "${numOfMoney} đ";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "account": MessageLookupByLibrary.simpleMessage("アカウント"),
        "accountSettings": MessageLookupByLibrary.simpleMessage("アカウント設定"),
        "accumulatedPoints": MessageLookupByLibrary.simpleMessage("累積ポイント"),
        "active": MessageLookupByLibrary.simpleMessage("アクティブ"),
        "addNewAddress": MessageLookupByLibrary.simpleMessage("新しい住所を追加"),
        "addNewConfirm": MessageLookupByLibrary.simpleMessage("追加を確認"),
        "addNewPaymentMethod":
            MessageLookupByLibrary.simpleMessage("新しい支払い方法を追加"),
        "additionalChargeFree": m0,
        "address": MessageLookupByLibrary.simpleMessage("住所"),
        "all": MessageLookupByLibrary.simpleMessage("すべて"),
        "alreadyHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("アカウントをお持ちですか？"),
        "apply": MessageLookupByLibrary.simpleMessage("適用"),
        "areUSureCancelOrder":
            MessageLookupByLibrary.simpleMessage("この注文をキャンセルしてもよろしいですか?"),
        "back": MessageLookupByLibrary.simpleMessage("戻ってくる"),
        "backToHome": MessageLookupByLibrary.simpleMessage("ホームに戻る"),
        "bank": MessageLookupByLibrary.simpleMessage("銀行"),
        "birthday": MessageLookupByLibrary.simpleMessage("生年月日"),
        "cancelOrder": MessageLookupByLibrary.simpleMessage("注文をキャンセル"),
        "cancelOrderForm": MessageLookupByLibrary.simpleMessage("注文をキャンセル"),
        "cancelOrderReason": MessageLookupByLibrary.simpleMessage("キャンセルの理由"),
        "cancelOrderSucceed": MessageLookupByLibrary.simpleMessage(
            "注文を正常にキャンセルしました！\n支払った金額は、24営業時間以内にFamily Healthウォレットに返金されます！"),
        "cancelled": MessageLookupByLibrary.simpleMessage("キャンセル済み"),
        "cardAccountNumber": MessageLookupByLibrary.simpleMessage("口座番号"),
        "cardholderName": MessageLookupByLibrary.simpleMessage("カード名義人"),
        "cart": MessageLookupByLibrary.simpleMessage("カート"),
        "cashPayment": MessageLookupByLibrary.simpleMessage("現金払い"),
        "changeCoupon": MessageLookupByLibrary.simpleMessage("サービス/クーポンを変更したい"),
        "changePaymentMethod": MessageLookupByLibrary.simpleMessage("支払い方法を変更"),
        "changedPasswordSucceed": MessageLookupByLibrary.simpleMessage(
            "パスワードが正常に変更されました！\nサービスを利用するためにログインしてください。"),
        "chat": MessageLookupByLibrary.simpleMessage("チャット"),
        "chatWithKTV": MessageLookupByLibrary.simpleMessage("技術者とチャットする"),
        "choose": MessageLookupByLibrary.simpleMessage("選択"),
        "choosePaymentMethod": MessageLookupByLibrary.simpleMessage("支払い方法を選択"),
        "citizenIdHint": MessageLookupByLibrary.simpleMessage(
            "市民IDカードの表と裏の画像を2枚アップロードしてください。"),
        "citizenIdImage": MessageLookupByLibrary.simpleMessage("市民ID画像"),
        "cityOfWork": MessageLookupByLibrary.simpleMessage("勤務する都市"),
        "clearAllFilter": MessageLookupByLibrary.simpleMessage("クリア"),
        "client": MessageLookupByLibrary.simpleMessage("クライアント"),
        "collaborator": MessageLookupByLibrary.simpleMessage("協力者"),
        "commissionPolicy": MessageLookupByLibrary.simpleMessage("コミッションポリシー"),
        "complainAboutOrder":
            MessageLookupByLibrary.simpleMessage("この注文についてクレームをつける"),
        "completed": MessageLookupByLibrary.simpleMessage("完了"),
        "completedOrder": MessageLookupByLibrary.simpleMessage("注文完了"),
        "confirm": MessageLookupByLibrary.simpleMessage("確認"),
        "confirmCancelOrder":
            MessageLookupByLibrary.simpleMessage("注文のキャンセルを確認"),
        "confirmDeleteConversationDescription":
            MessageLookupByLibrary.simpleMessage("この会話を削除してもよろしいですか？"),
        "confirmDeleteConversationTitle":
            MessageLookupByLibrary.simpleMessage("会話を削除する"),
        "confirmOTPCode": MessageLookupByLibrary.simpleMessage("OTPコードを確認"),
        "confirmPassword": MessageLookupByLibrary.simpleMessage("パスワードを確認"),
        "confirmPayment": MessageLookupByLibrary.simpleMessage("注文を確認"),
        "continuation": MessageLookupByLibrary.simpleMessage("続ける"),
        "continueCancelOrder":
            MessageLookupByLibrary.simpleMessage("キャンセルを続ける"),
        "currentAddress": MessageLookupByLibrary.simpleMessage("現在の住所"),
        "customerReview": MessageLookupByLibrary.simpleMessage("顧客のレビュー"),
        "delete": MessageLookupByLibrary.simpleMessage("削除"),
        "deleteAddress": MessageLookupByLibrary.simpleMessage("住所を削除"),
        "depositForPreOrder": m1,
        "description": MessageLookupByLibrary.simpleMessage("説明"),
        "didNotReceiveTheOTPCode":
            MessageLookupByLibrary.simpleMessage("OTPコードを受け取りませんでしたか？"),
        "districtOfWork": MessageLookupByLibrary.simpleMessage("勤務する区"),
        "dontHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("アカウントをお持ちではありませんか？"),
        "dontWannaUseService":
            MessageLookupByLibrary.simpleMessage("このサービスをもう使用したくない"),
        "email": MessageLookupByLibrary.simpleMessage("メール"),
        "enterMessage": MessageLookupByLibrary.simpleMessage("メッセージを入力"),
        "enterTheCorrectOTPCode": MessageLookupByLibrary.simpleMessage(
            "OTPを正常に確認しました。\n サービスを利用するにはログインしてください。"),
        "enterTheOTPCode": m2,
        "enterYourPhoneNumberToReceiveCode":
            MessageLookupByLibrary.simpleMessage(
                "パスワードリセットのOTPを受け取るために、登録済みの電話番号を入力してください。"),
        "errorEmpty": m3,
        "expertise": MessageLookupByLibrary.simpleMessage("専門知識"),
        "familyHealthWallet":
            MessageLookupByLibrary.simpleMessage("ファミリーヘルスウォレット"),
        "filter": MessageLookupByLibrary.simpleMessage("フィルター"),
        "forgotPassword": MessageLookupByLibrary.simpleMessage("パスワードを忘れましたか？"),
        "forgotYourPassword":
            MessageLookupByLibrary.simpleMessage("パスワードを忘れましたか？"),
        "friday": MessageLookupByLibrary.simpleMessage("金曜日"),
        "fullName": MessageLookupByLibrary.simpleMessage("氏名"),
        "gender": MessageLookupByLibrary.simpleMessage("性別"),
        "goBack": MessageLookupByLibrary.simpleMessage("戻る"),
        "helloWorld": MessageLookupByLibrary.simpleMessage("おはよう!"),
        "home": MessageLookupByLibrary.simpleMessage("ホーム"),
        "inProgress": MessageLookupByLibrary.simpleMessage("進行中"),
        "infoNContact": MessageLookupByLibrary.simpleMessage("情報 & 連絡先"),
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
        "logout": MessageLookupByLibrary.simpleMessage("ログアウト"),
        "luckyDrawTitle": MessageLookupByLibrary.simpleMessage("ラッキースピン"),
        "luckyNumberManagement":
            MessageLookupByLibrary.simpleMessage("ラッキーナンバー管理"),
        "messages": MessageLookupByLibrary.simpleMessage("メッセージ"),
        "monday": MessageLookupByLibrary.simpleMessage("月曜日"),
        "monthlyCombo": MessageLookupByLibrary.simpleMessage("月間コンボ"),
        "newPassword": MessageLookupByLibrary.simpleMessage("新しいパスワード"),
        "notHaveAddressNPleaseAddNewOne": MessageLookupByLibrary.simpleMessage(
            "住所が追加されていません。\n新しい住所を追加してください！"),
        "note": MessageLookupByLibrary.simpleMessage("注意:"),
        "noteOne": MessageLookupByLibrary.simpleMessage(
            "露出度の高い画像をアップロードしないでください。顔がはっきりと分かり、明るく、真面目な画像にしてください。"),
        "noteTwo": MessageLookupByLibrary.simpleMessage(
            "露出度の高い画像をアップロードしないでください。顔がはっきりと分かり、明るく、真面目な画像にしてください。"),
        "numOfMinutes": m5,
        "numOfReviews": m6,
        "numOfSelectedServices": m7,
        "onlyFrom": MessageLookupByLibrary.simpleMessage("からのみ"),
        "or": MessageLookupByLibrary.simpleMessage("または以下でログイン"),
        "orderCode": MessageLookupByLibrary.simpleMessage("注文コード"),
        "orderConfirm": MessageLookupByLibrary.simpleMessage("注文確認"),
        "orderDetail": MessageLookupByLibrary.simpleMessage("注文詳細"),
        "orderInfo": MessageLookupByLibrary.simpleMessage("注文情報"),
        "orderJourney": MessageLookupByLibrary.simpleMessage("注文の進捗"),
        "orderManagement": MessageLookupByLibrary.simpleMessage("注文管理"),
        "orderTime": MessageLookupByLibrary.simpleMessage("注文時間"),
        "ordered": MessageLookupByLibrary.simpleMessage("注文済み"),
        "orders": MessageLookupByLibrary.simpleMessage("注文"),
        "other": MessageLookupByLibrary.simpleMessage("その他"),
        "password": MessageLookupByLibrary.simpleMessage("パスワード"),
        "passwordNotMatching":
            MessageLookupByLibrary.simpleMessage("パスワードと確認用パスワードが一致しません。"),
        "pay": MessageLookupByLibrary.simpleMessage("支払う"),
        "payAfterUsingTheService":
            MessageLookupByLibrary.simpleMessage("サービス利用後に支払う"),
        "paymentDetail": MessageLookupByLibrary.simpleMessage("支払い詳細"),
        "paymentInAdvanceRequired":
            MessageLookupByLibrary.simpleMessage("前払いが必要です"),
        "paymentManagement": MessageLookupByLibrary.simpleMessage("支払い管理"),
        "paymentMethod": MessageLookupByLibrary.simpleMessage("支払方法"),
        "personalImageWarning":
            MessageLookupByLibrary.simpleMessage("少なくとも2枚の画像を追加してください"),
        "personalImages": MessageLookupByLibrary.simpleMessage("個人の画像を追加"),
        "personalNSecurity":
            MessageLookupByLibrary.simpleMessage("個人 & セキュリティ"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("電話番号"),
        "pleaseEntering": MessageLookupByLibrary.simpleMessage("入力してください"),
        "pleaseReEnterTheNewPassword":
            MessageLookupByLibrary.simpleMessage("アカウントの新しいパスワードを再入力してください！"),
        "prepare": MessageLookupByLibrary.simpleMessage("準備中"),
        "priceList": MessageLookupByLibrary.simpleMessage("料金表"),
        "profile": MessageLookupByLibrary.simpleMessage("プロフィール"),
        "promotion": MessageLookupByLibrary.simpleMessage("プロモーション"),
        "promotionPrice": MessageLookupByLibrary.simpleMessage("プロモーション"),
        "qrCode": MessageLookupByLibrary.simpleMessage("QRコード"),
        "qrCodeManagement": MessageLookupByLibrary.simpleMessage("個人QRコード管理"),
        "reOrder": MessageLookupByLibrary.simpleMessage("再注文"),
        "reasonDetail": MessageLookupByLibrary.simpleMessage("発生した問題の詳細"),
        "received": MessageLookupByLibrary.simpleMessage("受信済み"),
        "referralCode": MessageLookupByLibrary.simpleMessage("紹介コード（あれば）"),
        "register": MessageLookupByLibrary.simpleMessage("登録"),
        "registration": MessageLookupByLibrary.simpleMessage("登録"),
        "resendCodeNow": MessageLookupByLibrary.simpleMessage("今すぐコードを再送信！"),
        "resetPassword": MessageLookupByLibrary.simpleMessage("パスワードをリセット"),
        "reviewed": MessageLookupByLibrary.simpleMessage("レビュー済み"),
        "saturday": MessageLookupByLibrary.simpleMessage("土曜日"),
        "save": MessageLookupByLibrary.simpleMessage("保存"),
        "saveEdit": MessageLookupByLibrary.simpleMessage("編集を保存"),
        "saved": MessageLookupByLibrary.simpleMessage("保存済み"),
        "savingTitle": MessageLookupByLibrary.simpleMessage("小さな貯金が大きくなる"),
        "search": MessageLookupByLibrary.simpleMessage("検索"),
        "seeMoreComments": MessageLookupByLibrary.simpleMessage("コメントをもっと見る"),
        "selectCalendar": MessageLookupByLibrary.simpleMessage("カレンダーを選択"),
        "selectPromotion": MessageLookupByLibrary.simpleMessage("プロモーションを選択"),
        "selected": MessageLookupByLibrary.simpleMessage("選択済み"),
        "sendYourInformation": MessageLookupByLibrary.simpleMessage("情報を送信する"),
        "sent": MessageLookupByLibrary.simpleMessage("送信済み"),
        "sentDate": m8,
        "sentHoursAgo": m9,
        "sentMinutesAgo": m10,
        "serveTime": MessageLookupByLibrary.simpleMessage("サービス時間"),
        "service": MessageLookupByLibrary.simpleMessage("サービス"),
        "servicePrice": MessageLookupByLibrary.simpleMessage("サービス料金合計"),
        "serviceUsedTime": MessageLookupByLibrary.simpleMessage("サービス利用時間"),
        "services": MessageLookupByLibrary.simpleMessage("サービス"),
        "signIn": MessageLookupByLibrary.simpleMessage("ログイン"),
        "signInNow": MessageLookupByLibrary.simpleMessage("今すぐログイン！"),
        "signUpNow": MessageLookupByLibrary.simpleMessage("今すぐ登録！"),
        "staff": MessageLookupByLibrary.simpleMessage("スタッフ"),
        "status": MessageLookupByLibrary.simpleMessage("ステータス"),
        "succeed": MessageLookupByLibrary.simpleMessage("成功"),
        "sunday": MessageLookupByLibrary.simpleMessage("日曜日"),
        "surchargePrice": MessageLookupByLibrary.simpleMessage("追加料金"),
        "takeReview": MessageLookupByLibrary.simpleMessage("レビューを書く"),
        "technician": MessageLookupByLibrary.simpleMessage("技術者"),
        "technicianInProgressed":
            MessageLookupByLibrary.simpleMessage("技術者が進行中です"),
        "technicianReceived":
            MessageLookupByLibrary.simpleMessage("技術者が注文を受け取りました"),
        "thursday": MessageLookupByLibrary.simpleMessage("木曜日"),
        "time": MessageLookupByLibrary.simpleMessage("時間"),
        "totalAmount": MessageLookupByLibrary.simpleMessage("合計金額"),
        "totalPrice": MessageLookupByLibrary.simpleMessage("合計支払い"),
        "transactionHistories": MessageLookupByLibrary.simpleMessage("取引履歴"),
        "transactionHistory": MessageLookupByLibrary.simpleMessage("取引履歴"),
        "tuesday": MessageLookupByLibrary.simpleMessage("火曜日"),
        "urgent": MessageLookupByLibrary.simpleMessage("緊急"),
        "usedPhone": MessageLookupByLibrary.simpleMessage(
            "この電話番号はすでに使用されています。再入力してください。"),
        "username": MessageLookupByLibrary.simpleMessage("ユーザー名"),
        "viewAll": MessageLookupByLibrary.simpleMessage("すべて表示"),
        "viewOrder": MessageLookupByLibrary.simpleMessage("注文を確認"),
        "viewOrderJourney": MessageLookupByLibrary.simpleMessage("注文の進捗を見る"),
        "viewed": MessageLookupByLibrary.simpleMessage("閲覧済み"),
        "vnd": m11,
        "voucher": MessageLookupByLibrary.simpleMessage("バウチャー"),
        "voucherManagement": MessageLookupByLibrary.simpleMessage("バウチャー管理"),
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
