import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinCodeFieldWidget extends StatelessWidget {
  const PinCodeFieldWidget({
    required this.onChanged,
    super.key,
  });
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      cursorColor: Theme.of(context).colorScheme.onSurface,
      separatorBuilder: (_, _) => 6.43.toSizedBoxHorizontal,
      enableActiveFill: true,
      onChanged: onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ],

      mainAxisAlignment: MainAxisAlignment.center,
      // hintCharacter: '0',
      textStyle: TextStyle(
        // fontFamily: 'Inter',
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      // hintStyle: const TextStyle(
      //   color: Color(0xffD0D5DD),
      //   fontFamily: 'Inter',
      //   fontSize: 30,
      //   fontWeight: FontWeight.w500,
      // ),
      appContext: context,
      length: 6,
      backgroundColor: Colors.transparent,
      pinTheme: PinTheme(
        activeBorderWidth: 0.3,
        activeColor: Theme.of(context).colorScheme.primary,
        fieldOuterPadding: EdgeInsets.zero,
        fieldHeight: 48,
        fieldWidth: 48,
        selectedFillColor: Theme.of(context).colorScheme.surfaceContainerLow,
        selectedBorderWidth: 0.3,
        selectedColor: Theme.of(context).colorScheme.primary,
        shape: PinCodeFieldShape.box,
        activeFillColor: Colors.transparent,
        inactiveFillColor: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        inactiveBorderWidth: 0.3,
        inactiveColor: Theme.of(context).colorScheme.surfaceContainerLow,
      ),
      keyboardType: TextInputType.number,
    );
  }
}
