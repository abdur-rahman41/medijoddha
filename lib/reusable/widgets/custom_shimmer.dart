import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class CustomShimmer extends StatelessWidget {
  final Widget child;
  const CustomShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      duration: const Duration(seconds: 3),
      interval: const Duration(seconds: 1),
      color: Colors.grey.shade100,
      colorOpacity: 1,
      enabled: true,
      direction: const ShimmerDirection.fromLTRB(), 
      child: child,
    );
  }
}