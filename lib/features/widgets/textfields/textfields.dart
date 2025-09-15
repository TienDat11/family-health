import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:pinput/pinput.dart';

part 'ui_text_field.dart';
part 'ui_secure_field.dart';
part 'ui_otp_text_field.dart';
part 'ui_phone_field.dart';
part 'ui_text_area.dart';
part 'ui_calendar_field.dart';
part 'ui_hour_field.dart';
part 'ui_minute_field.dart';
part 'ui_select_field.dart';
part 'ui_chat_text_field.dart';
part 'ui_technician_select_field.dart';
part 'ui_month_calendar_field.dart';
part 'ui_date_calendar_field.dart';
part 'ui_hour_minute_field.dart';
part 'ui_safe_text_field.dart';

typedef OnCodeEnteredCompletion = void Function(String value);
typedef OnCodeChanged = void Function(bool isEnabled, String value);

typedef OnPhoneChanged = void Function(bool isValid, String phoneNumber);
typedef OnTextChanged = void Function(String s);
typedef OnValidated = String? Function(String s);
typedef OnDateTimeSelected = void Function(DateTime);
typedef OnHourMinuteChanged = void Function(int hour, int minute);
