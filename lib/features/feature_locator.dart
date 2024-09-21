import 'package:get_it/get_it.dart';
import 'package:glasses/domain/domain_locator.dart';
import 'package:glasses/features/pages/chat/bloc/chat_bloc.dart';
import 'package:glasses/features/pages/conversation/bloc/conversation_bloc.dart';
import 'package:glasses/features/pages/forgot/bloc/forgot_password_bloc.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/otp/bloc/enter_otp_bloc.dart';
import 'package:glasses/features/pages/reset-password/bloc/reset_password_bloc.dart';
import 'package:glasses/features/pages/service/bloc/service_list_bloc.dart';
import 'package:glasses/features/pages/signin/bloc/signin_bloc.dart';
import 'package:glasses/features/pages/signup/bloc/signup_bloc.dart';
import 'package:glasses/features/pages/usertype/bloc/user_type_bloc.dart';

final featureLocator = GetIt.instance;

void setupFeatureLocator() {
  // home_bloc
  featureLocator.registerFactory<HomeBloc>(
    () => HomeBloc(
      fetchAllBanners: domainLocator(),
      fetchTrademarks: domainLocator(),
    ),
  );

  featureLocator.registerFactory<SignInBloc>(
    () => SignInBloc(
      loginUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<UserTypeBloc>(
    () => UserTypeBloc(),
  );

  featureLocator.registerFactory<EnterOtpBloc>(() => EnterOtpBloc());

  featureLocator.registerFactory<ForgotPasswordBloc>(
    () => ForgotPasswordBloc(),
  );

  featureLocator.registerFactory<SignUpBloc>(
    () => SignUpBloc(),
  );

  featureLocator.registerFactory<ResetPasswordBloc>(
    () => ResetPasswordBloc(),
  );

  featureLocator.registerFactory<ServiceListBloc>(
    () => ServiceListBloc(fetchServiceListUseCase: domainLocator()),
  );

  featureLocator.registerFactory<ChatBloc>(
    () => ChatBloc(
      fetchChatListUseCase: domainLocator(),
      deleteConversationUseCase: domainLocator(),
      searchConversationUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ConversationBloc>(
    () => ConversationBloc(
      sendMessageUseCase: domainLocator(),
      fetchConversationUseCase: domainLocator(),
    ),
  );
}
