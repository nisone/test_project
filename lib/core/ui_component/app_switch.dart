import 'package:flutter/material.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({
    required this.onChanged,
    required this.value,
    super.key,
    this.activeTrackColor,
  });
  final ValueChanged<bool> onChanged;
  final bool value;
  final Color? activeTrackColor;
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      alignment: Alignment.centerRight,
      scale: 0.7,
      child: Switch(
        activeTrackColor: activeTrackColor,
        inactiveThumbColor: const Color(
          0xffffffff,
        ),
        inactiveTrackColor: const Color(
          0xffd1d5db,
        ),
        trackOutlineColor: WidgetStateColor.resolveWith(
          (_) => const Color(0x00000000),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
