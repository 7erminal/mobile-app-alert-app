import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class BodyHeading extends StatelessWidget {
  final String text;
  const BodyHeading({
    required this.text,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(text: text, fontSize: BrandValues.defaultLargeFontSize, textColor: BrandColors.black, fontWeight: BrandValues.bodyTextFontWeight);
  }
}
