import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class BodyTextGrey extends StatelessWidget {
  final String text;
  const BodyTextGrey({
    required this.text,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(text: text, fontSize: BrandValues.defaultFontSize, textColor: BrandColors.grey, fontWeight: BrandValues.bodyTextFontWeightLight);
  }
}
