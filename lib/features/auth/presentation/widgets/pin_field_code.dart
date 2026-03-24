import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../core/utilis/constants/colors.dart';

Widget pinField({required BuildContext context}) {
   double screenWidth = MediaQuery.of(context).size.width;

   double responsiveSize = screenWidth * 0.18;

   if (responsiveSize > 80) responsiveSize = 80;

  return PinCodeTextField(
    cursorColor: ColorManger.primaryColor, // هنا بتحدد لون علامة الكتابة
    appContext: context,
    length: 4,
    keyboardType: TextInputType.number,
    obscureText: true,
    obscuringCharacter: '●',
     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    textStyle: TextStyle(
      color: ColorManger.primaryColor,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    animationType: AnimationType.fade,
    pinTheme: PinTheme(
      shape: PinCodeFieldShape.box,
      borderRadius: BorderRadius.circular(10),
      fieldHeight: responsiveSize, // حجم مرن
      fieldWidth: responsiveSize,  // حجم مرن
      activeFillColor: ColorManger.containersColor,
      selectedFillColor: ColorManger.containersColor,
      inactiveFillColor: ColorManger.containersColor,
      inactiveColor: ColorManger.containersColor,
      activeColor: ColorManger.containersColor,
      selectedColor: ColorManger.containersColor,
    ),
    enableActiveFill: true,
    onChanged: (value) {},
  );
}