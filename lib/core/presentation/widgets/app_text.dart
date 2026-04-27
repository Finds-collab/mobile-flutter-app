import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText extends StatelessWidget {
  const AppText({
    required this.text, super.key,
    this.size = 16,
    this.fontWeight = FontWeight.w400,
    this.textAlign = TextAlign.left,
    this.textTheme,
    this.overflow,
    this.letterSpacing = 1,
    this.maxLines,
    this.color,
    this.height,
    this.decoration,
    this.style,
  });
  final double size;
  final FontWeight? fontWeight;
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final TextTheme? textTheme;
  final double? letterSpacing;
  final double? height;
  final int? maxLines;
  final TextDecoration? decoration;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: overflow,
      textAlign: textAlign,
      maxLines: maxLines,
      style: style?.copyWith(
            color: color,
            fontSize: size.sp,
            fontWeight: fontWeight,
            height: height?.h,
            decoration: decoration,
          ) ??
          GoogleFonts.bioRhyme(
            color: color,
            fontSize: size.sp,
            fontWeight: fontWeight,
            height: height?.h,
            decoration: decoration,
            // letterSpacing: letterSpacing,
            textStyle: Theme.of(context).textTheme.bodyLarge,
          ),
    );
  }
}
