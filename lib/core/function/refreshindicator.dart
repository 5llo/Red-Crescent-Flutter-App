// ignore: file_names
import 'package:red_crescent/core/constant/color.dart';
import 'package:flutter/material.dart';

class MyRefreshWidget extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;

  const MyRefreshWidget({super.key, required this.onRefresh, required this.child});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColor.primary,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
