import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/usertype/bloc/user_type_bloc.dart';
import 'package:glasses/features/pages/usertype/user_type_screen_mixin.dart';
import 'package:glasses/features/pages/usertype/widgets/user_type_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class UserTypeScreen extends StatefulWidget {
  const UserTypeScreen({super.key});

  @override
  State<UserTypeScreen> createState() => _UserTypeScreenState();
}

class _UserTypeScreenState extends State<UserTypeScreen>
    with UserTypeScreenMixin {
  late UserTypeBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<UserTypeBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BaseView(
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            children: [
              SvgPicture.asset(
                UISvgs.bannerHeaderSvg,
                width: MediaQuery.of(context).size.width,
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                  child: _buildUserTypeForm(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserTypeForm() {
    return Column(
      children: [
        UIText(
          title: context.whoAreYou,
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp18,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            BlocSelector<UserTypeBloc, UserTypeState, UserType>(
              selector: (state) => state.type,
              builder: (context, type) {
                return UserTypeWidget(
                  type: UserType.client,
                  title: context.client,
                  thumbnail: UIImages.customers,
                  isSelected: type == UserType.client,
                  onChanged: (type) {
                    _bloc.add(UserTypeChanged(type: type));
                  },
                );
              },
            ),
            BlocSelector<UserTypeBloc, UserTypeState, UserType>(
              selector: (state) => state.type,
              builder: (context, type) {
                return UserTypeWidget(
                  type: UserType.technician,
                  title: context.technician,
                  thumbnail: UIImages.technicians,
                  isSelected: type == UserType.technician,
                  onChanged: (type) {
                    _bloc.add(UserTypeChanged(type: type));
                  },
                );
              },
            ),
            BlocSelector<UserTypeBloc, UserTypeState, UserType>(
              selector: (state) => state.type,
              builder: (context, type) {
                return UserTypeWidget(
                  type: UserType.collaborator,
                  title: context.collaborator,
                  thumbnail: UIImages.collaborators,
                  isSelected: type == UserType.collaborator,
                  onChanged: (type) {
                    _bloc.add(UserTypeChanged(type: type));
                  },
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        UIFullFillButton(
          onPressed: onContinue,
          isFullWidth: true,
          backgroundColor: UIColors.primary,
          child: UIText(
            title: context.continuation,
            titleColor: UIColors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  void onContinue() {
    final selectedType = _bloc.state.type;

    if (selectedType == UserType.client) {
      AutoRouter.of(context).push(SignUpRoute(userType: UserType.client));
    } else if (selectedType == UserType.technician) {
      AutoRouter.of(context).push(const TechnicianSignUpRoute());
    } else {
      AutoRouter.of(context).push(SignUpRoute(userType: UserType.collaborator));
    }
  }
}
