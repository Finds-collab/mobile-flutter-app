import 'package:auto_route/auto_route.dart';
import 'package:fan_carousel_image_slider/fan_carousel_image_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/buttons.dart';
import 'package:flutter_boilerplate/core/utils/utils.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            43.verticalSpace,
            Assets.images.png.finds.image(width: 60.sp),
            31.verticalSpace,
            Expanded(
              child: FanCarouselImageSlider.sliderType1(
                imagesLink: [
                  Assets.images.png.introImageA.path,
                  Assets.images.png.introImageB.path,
                  Assets.images.png.introImageC.path,
                  Assets.images.png.introImageD.path,
                ],
                isAssets: true,
                autoPlay: false,
                imageRadius: 16,
                sliderHeight: MediaQuery.of(context).size.width * 0.8,
                isClickable: false,
                indicatorActiveColor: const Color(0xff2B2B29),
                indicatorDeactiveColor: const Color(0xff817B76),
              ),
            ),
            24.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  Assets.images.svg.findsLogo.svg(width: 155.w),
                  24.verticalSpace,
                  const AppText(
                    text:
                        'Find and buy stylist-curated fashion — all from a photo',
                    textAlign: TextAlign.center,
                    size: 20,
                    color: AppColors.darkTaupe,
                    height: 1.5,
                  ),
                  39.verticalSpace,
                  CustomButton(
                    title: 'Get started',
                    onPressed: () {
                      context.router.push(const AuthenticationRoute());
                    },
                  ),
                ],
              ),
            ),
            40.verticalSpace,
          ],
        ),
      ),
    );
  }
}
