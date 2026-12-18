import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class BodyTextBlack extends StatelessWidget {
  final String text;
  const BodyTextBlack({
    required this.text,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(text: text, fontSize: BrandValues.defaultFontSize, textColor: BrandColors.black, fontWeight: BrandValues.bodyTextFontWeightLight);
  }
}
