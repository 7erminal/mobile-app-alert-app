import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class Pill extends StatelessWidget {
  final String title;
	final Color? backgroundColor;
  final VoidCallback onPressed;
	bool isSelected = false;

  Pill({
		super.key,
		required this.title,
		required this.onPressed,
		required this.backgroundColor,
		this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
	return Column(
		mainAxisSize: MainAxisSize.min,
	  children: [
	    ElevatedButton(
	      onPressed: onPressed,
	      style: ElevatedButton.styleFrom(
	    	backgroundColor: backgroundColor,
	    	foregroundColor: Colors.white,
	    	padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
	    	shape: const StadiumBorder(),
	      ),
	      child: CustomText(text: title, fontSize: BrandValues.defaultSmallFontSize, textColor: BrandColors.white),
	    ),
		isSelected ? const SizedBox(height: 4) : const SizedBox.shrink(),
		isSelected ?
		ShaderMask(
		  shaderCallback: (bounds) => const LinearGradient(
		    colors: [Colors.transparent, BrandColors.secondaryColorDark, Colors.transparent],
		    stops: [0.0, 0.5, 1.0],
		  ).createShader(bounds),
		  child: Container(
		    height: 1,
				width: 40,
		    color: Colors.white,
		  ),
		) : const SizedBox.shrink(),
  ],
	);
  }
}
