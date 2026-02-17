import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.hint,
    this.disableSuffixConstraint = false,
    this.suffixIcon,
    this.onSuffixTap,
    this.controller,
    this.focusNode,
    this.fillColor,
    this.label,
    this.isPhoneField = false,
    this.maxLines = 1,
    this.onTap,
    this.initialValue,
    this.onChanged,
    this.validator,
    this.obscureText,
    this.maxLength,
    this.minLines,
    this.keyboardType,
    this.borderRadius,
    this.prefix,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.onTapOutside,
    this.isSuffixIconLoading,
    this.isUserNameExist,
    this.inputFormatters,
    this.readOnly,
    this.centerText,
    this.contentHorizontalPadding,
    this.contentVerticalPadding,
    this.focusColor,
    this.prefixHeight,
    this.prefixText,
    this.autovalidateMode,
    this.errorText,
    this.borderSideColor,
    this.hasFillColor,
    // this.expands = false,
  });
  final String? hint;
  final String? label;
  final double? borderRadius;
  final void Function(String)? onChanged;
  final bool? isPhoneField;
  final Widget? suffixIcon;
  final int? maxLines;
  final String? initialValue;
  final VoidCallback? onTap;
  final VoidCallback? onSuffixTap;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Color? fillColor;
  final bool? obscureText;
  final int? maxLength;
  final int? minLines;
  final String? prefix;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onEditingComplete;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(PointerDownEvent)? onTapOutside;
  final bool? isSuffixIconLoading;
  final bool? isUserNameExist;
  final List<TextInputFormatter>? inputFormatters;
  final bool? readOnly;
  final bool? centerText;
  final double? contentHorizontalPadding;
  final double? contentVerticalPadding;
  final Color? focusColor;
  final double? prefixHeight;
  final String? prefixText;
  final AutovalidateMode? autovalidateMode;
  final String? errorText;
  final Color? borderSideColor;
  final bool? hasFillColor;
  // final bool expands;
  final bool disableSuffixConstraint;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // textAlignVertical: expands
      //     ? TextAlignVertical.top
      //     : TextAlignVertical.center,
      // expands: expands,
      autovalidateMode: autovalidateMode,
      onChanged: onChanged,
      textAlign: centerText == true ? TextAlign.center : TextAlign.start,
      onTapOutside:
          onTapOutside ??
          (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
      onFieldSubmitted: onFieldSubmitted,
      initialValue: initialValue,
      focusNode: focusNode,
      controller: controller,
      autocorrect: false,
      onTap: onTap,
      maxLength: maxLength,
      minLines: minLines,
      readOnly: readOnly ?? onTap != null,
      keyboardType: isPhoneField! ? TextInputType.phone : keyboardType,
      maxLines: maxLines,
      onEditingComplete: onEditingComplete,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        prefixIconConstraints: const BoxConstraints(
          maxWidth: 40,
          maxHeight: 40,
        ),
        prefixIcon: prefix != null
            ? Padding(
                padding: const EdgeInsets.only(left: 10),
                child: SvgPicture.asset(
                  prefix!,
                  height: prefixHeight,
                  width: prefixHeight,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .8),
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
        prefixText: prefixText,
        contentPadding: EdgeInsets.symmetric(
          horizontal: contentHorizontalPadding ?? 10,
          vertical: contentVerticalPadding ?? 10,
        ),
        suffixIconConstraints: disableSuffixConstraint
            ? null
            : const BoxConstraints(
                maxWidth: 30,
                maxHeight: 30,
              ),
        suffixIcon: isSuffixIconLoading != null && isSuffixIconLoading == true
            ? const Padding(
                padding: EdgeInsets.only(right: 10),
                child: SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.5,
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(
                  right: 10,
                ),
                child: GestureDetector(
                  onTap: suffixIcon == null ? () {} : onSuffixTap,
                  child: suffixIcon != null
                      ? suffixIcon!
                      // SvgPicture.asset(
                      //     suffixIcon!,
                      //     height: 30,
                      //     colorFilter: ColorFilter.mode(
                      //       isUserNameExist != null && isUserNameExist == false
                      //           ? Theme.of(context).colorScheme.primary
                      //           : Theme.of(
                      //               context,
                      //             ).colorScheme.onSurface.withValues(alpha: .8),
                      //       BlendMode.srcIn,
                      //     ),
                      //   )
                      : const SizedBox(),
                ),
              ),
        hintStyle: TextStyle(
          color: CupertinoColors.systemGrey,
          fontSize: 17,
        ),
        hintText: hint,
        label: label == null
            ? null
            : Text(
                label!,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12),
          borderSide: BorderSide(
            width: 0.1,
            color: borderSideColor ?? Colors.transparent,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12),
          borderSide: BorderSide(
            color: focusColor ?? Theme.of(context).colorScheme.primary,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 0.5,
          ),
        ),
        filled: hasFillColor ?? true,
        fillColor:
            fillColor ?? Theme.of(context).colorScheme.surfaceContainerLow,
        errorText: errorText,
      ),
      validator: errorText != null ? null : validator,
      obscureText: obscureText ?? false,
    );
  }
}
