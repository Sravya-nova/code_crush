import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';

/// A reusable Scaffold that applies standard padding and structure.
class AppScaffold extends StatelessWidget {
  final Widget body;
  final Widget? appBarTitle;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final bool usePadding;

  const AppScaffold({
    super.key,
    required this.body,
    this.appBarTitle,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.usePadding = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarTitle != null
          ? AppBar(
              title: appBarTitle,
              actions: actions,
              centerTitle: true,
            )
          : null,
      body: SafeArea(
        child: Padding(
          padding: usePadding
              ? const EdgeInsets.symmetric(horizontal: AppSizes.p16)
              : EdgeInsets.zero,
          child: body,
        ),
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
