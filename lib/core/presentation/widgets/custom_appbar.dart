import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:flutter_boilerplate/core/presentation/theme/theme.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {

  CustomAppBar(
      {Key? key,
      this.title,
      this.useInAppArrow = false,
      this.shrinkAppBar = false})
      : preferredSize = const Size.fromHeight(50.0),
        super(key: key);
  final String? title;
  final bool useInAppArrow;
  final bool shrinkAppBar;

  @override
  final Size preferredSize;

  @override
  Widget build(BuildContext context) {
    return shrinkAppBar
        ? PreferredSize(
            preferredSize: const Size.fromHeight(0), // Set this height
            child: Container(),
          )
        : AppBar(
            // your customization here
            title: Text(
              title ?? '',
              style: AppTextStyle.subTitle2,
            ),
            leading: InkWell(
              onTap: () => Navigator.pop(context),
              child: const BackButtonIcon(),
            ),
            centerTitle: false,
            backgroundColor: AppColors.whiteShade1,
            foregroundColor: AppColors.black,
          );
  }
}
