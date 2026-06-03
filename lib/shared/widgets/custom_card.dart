import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';

/// A reusable Card widget with standard padding and elevation.
class CustomCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const CustomCard({
    super.key,
    required this.child,
    this.color,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSizes.p16),
        child: child,
      ),
    );
  }
}
