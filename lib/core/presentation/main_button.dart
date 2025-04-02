import 'package:flutter/material.dart';
import 'package:sign_lang_game/config/app_dimensions.dart';

import '../../config/colors.dart';

class MainButton extends StatelessWidget {
  final String? text;
  final VoidCallback onTap;
  final Widget? prefixWidget;
  final double? fontSize;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final Widget? suffixWidget;



  MainButton({
    super.key,
    this.text = '',
    required this.onTap,
    this.fontSize = 16,
    this.prefixWidget,
    this.suffixWidget,
    this.color = const Color(0xFFFFFF8D),
    this.textColor = Colors.black,
    this.borderColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppDimensions.getHeight(context, 6),
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          shape: MaterialStateProperty.all(RoundedRectangleBorder(
              side: BorderSide(color: borderColor!, width: 3, strokeAlign: BorderSide.strokeAlignOutside) ,
              borderRadius: BorderRadius.circular(25))),
          backgroundColor: MaterialStateProperty.all(color),

          padding: MaterialStateProperty.all(EdgeInsets.all(11)),
          elevation: MaterialStateProperty.all(5),
          shadowColor: MaterialStateProperty.all(Colors.black54.withOpacity(0.3)),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            prefixWidget ?? Container(),
            prefixWidget != null ? SizedBox(width: 8) : Container(),
            Text(text!,
              style: TextStyle(fontSize: fontSize, color: textColor),
              textAlign: TextAlign.center,),
            suffixWidget != null ? SizedBox(width: 8) : Container(),
            suffixWidget ?? Container(),
            const SizedBox(width: 8),

          ],
        ),
      ),
    );
  }
}
