import 'package:flutter/material.dart';

class CustomSlidingSegmentedControl extends StatelessWidget {
  const CustomSlidingSegmentedControl({
    required this.labels,
    required this.selectedIndex,
    required this.onChange,
    super.key,
    this.backgroundColor = const Color(0xFF5E5E62),
    this.activeColor = Colors.white,
    this.activeTextColor = const Color(0xFF00A859),
    this.inactiveTextColor = Colors.black, // Adjust based on background
    this.height = 60.0,
    this.pillPadding = const EdgeInsets.all(4),
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChange;
  final Color backgroundColor;
  final Color activeColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final double height;
  final EdgeInsets pillPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final segmentWidth = constraints.maxWidth / labels.length;

          return Stack(
            children: [
              // 1. The Dynamic Dividers
              // We place these behind the pill and labels
              Row(
                children: List.generate(labels.length, (index) {
                  // Don't show a divider for the first item
                  // AND hide divider if it's to the left
                  // or right of the selected index
                  final showDivider =
                      index != 0 &&
                      selectedIndex != index &&
                      selectedIndex != index - 1;

                  return Container(
                    width: segmentWidth,
                    alignment: Alignment.centerLeft,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: showDivider ? 1.0 : 0.0,
                      child: Container(
                        width: 1.2, // Thickness of the divider
                        height: height * 0.4, // Height of the divider
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                  );
                }),
              ),

              // 2. The Sliding Selection Pill
              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack, // Adds a slight "snap" overshoot
                alignment: Alignment(
                  -1.0 + (selectedIndex * (2.0 / (labels.length - 1))),
                  0,
                ),
                child: Padding(
                  padding: pillPadding,
                  child: Container(
                    width: segmentWidth - (pillPadding.horizontal),
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: activeColor,
                      borderRadius: BorderRadius.circular(height / 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 3. The Interactive Labels
              Row(
                children: List.generate(labels.length, (index) {
                  final isSelected = selectedIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => onChange(index),
                      behavior: HitTestBehavior.opaque,
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          style: TextStyle(
                            color: isSelected
                                ? activeTextColor
                                : inactiveTextColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                          child: Text(labels[index]),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CustomSlidingSegmentedControlSliverAppBarDelegate
    extends SliverPersistentHeaderDelegate {
  CustomSlidingSegmentedControlSliverAppBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 36;
  @override
  double get maxExtent => 36;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(
    CustomSlidingSegmentedControlSliverAppBarDelegate oldDelegate,
  ) {
    return false;
  }
}
