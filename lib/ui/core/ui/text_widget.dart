import 'package:flutter/material.dart';

class SmallText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? align;
  final double? fontSize;
  final TextStyle? style;

  const SmallText(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.align,
    this.fontSize,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: style ?? Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(color: color, fontWeight: fontWeight, fontSize: fontSize),
    );
  }
}

class MediumText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? align;
  final double? fontSize;
  final TextStyle? style;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? height;

  const MediumText(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.align,
    this.fontSize,
    this.style,
    this.overflow,
    this.maxLines,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: style ?? Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(color: color, fontWeight: fontWeight, fontSize: fontSize, height: height),
    );
  }
}

class LargeText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? align;
  final double? fontSize;
  final TextStyle? style;

  const LargeText(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.align,
    this.fontSize,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: style ?? Theme.of(
        context,
      ).textTheme.titleLarge?.copyWith(color: color, fontWeight: fontWeight, fontSize: fontSize),
    );
  }
}
