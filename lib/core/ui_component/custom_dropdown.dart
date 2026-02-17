import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
// import 'package:naija_impact/r.dart';

class AppDropDownWidget extends StatelessWidget {
  final Function(String?)? onChanged;
  final List<String> items;
  final String hint;
  final String? value;
  final bool? filled;
  final String? Function(String?)? validator;
  const AppDropDownWidget({
    super.key,
    required this.items,
    this.onChanged,
    required this.hint,
    this.value,
    this.validator,
    this.filled,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      icon: const Icon(CupertinoIcons.chevron_down_circle),
      elevation: 0,
      validator: validator,
      // padding: EdgeInsets.zero,
      menuMaxHeight: 300,
      padding: const EdgeInsets.only(right: 10, left: 16),
      hint: Text(hint).toBodyText(context),
      decoration: InputDecoration(
        fillColor: Theme.of(context).colorScheme.surfaceContainer,
        filled: filled ?? false,
        contentPadding: const EdgeInsets.only(right: 5, left: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: filled ?? false ? BorderSide.none : BorderSide(),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor.withValues(alpha: .5),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            10,
          ),
          borderSide: BorderSide(
            color: Theme.of(context).disabledColor.withValues(alpha: .2),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: .5,
          ),
        ),
      ),
      // underline: const SizedBox(),
      dropdownColor: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(10),
      isExpanded: true,
      initialValue: value,
      items: items
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(e),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}

// class CountryDropDownWidget extends StatefulWidget {
//   final Function(Country?)? onChanged;
//   final List<Country> items;
//   final String hint;
//   final Country? value;
//   final String? Function(Country?)? validator;
//   const CountryDropDownWidget({
//     super.key,
//     required this.items,
//     this.onChanged,
//     required this.hint,
//     this.value,
//     this.validator,
//   });

//   @override
//   State<CountryDropDownWidget> createState() => _CountryDropDownWidgetState();
// }

// class _CountryDropDownWidgetState extends State<CountryDropDownWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonFormField<Country>(
//         icon: SvgPicture.asset(AssetIcons.down2,
//             colorFilter: ColorFilter.mode(
//                 Theme.of(context).colorScheme.onSurface, BlendMode.srcIn)),
//         elevation: 0,
//         validator: widget.validator,
//         menuMaxHeight: 300,
//         padding: const EdgeInsets.only(right: 10, left: 16),
//         hint: Text(widget.hint).toBodyText(context),
//         decoration: InputDecoration(
//           fillColor: Theme.of(context).colorScheme.surfaceContainer,
//           filled: true,
//           contentPadding: const EdgeInsets.only(right: 5, left: 0),
//           border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide.none),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(
//                 color: Theme.of(context).colorScheme.error, width: .5),
//           ),
//         ),
//         dropdownColor: Theme.of(context).colorScheme.surfaceContainer,
//         borderRadius: BorderRadius.circular(10),
//         isExpanded: true,
//         initialValue: widget.value,
//         items: widget.items
//             .map((country) => DropdownMenuItem<Country>(
//                   value: country,
//                   child: Text(country.name.capitalize()),
//                 ))
//             .toList(),
//         onChanged: widget.onChanged);
//   }
// }
