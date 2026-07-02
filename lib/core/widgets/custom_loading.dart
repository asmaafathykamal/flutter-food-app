import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  final double size;
  final double strokeWidth;

  const CustomLoading({
    super.key,
    this.size = 32,
    this.strokeWidth = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}