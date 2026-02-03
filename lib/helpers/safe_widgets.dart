// lib/helpers/safe_widgets.dart
import 'package:flutter/material.dart';

/// Safe container that avoids Impeller issues
class SafeContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  
  const SafeContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.color,
    this.padding,
    this.margin,
    this.borderRadius,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        // NO shadows, gradients, or borders that cause Impeller issues
      ),
      child: child,
    );
  }
}

/// Safe network image that avoids Impeller issues
Widget safeNetworkImage(String url, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  return Image.network(
    url,
    width: width,
    height: height,
    fit: fit,
    filterQuality: FilterQuality.low, // Helps with rendering
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return Center(
        child: CircularProgressIndicator(
          value: loadingProgress.expectedTotalBytes != null
              ? loadingProgress.cumulativeBytesLoaded /
                  loadingProgress.expectedTotalBytes!
              : null,
        ),
      );
    },
    errorBuilder: (context, error, stackTrace) {
      return Container(
        color: Colors.grey[200],
        child: const Icon(Icons.error, color: Colors.red),
      );
    },
  );
}

/// Safe circle avatar without gradients
Widget safeCircleAvatar(String imageUrl, {double radius = 30.0}) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: Colors.grey[300],
    child: ClipOval(
      child: Image.network(
        imageUrl,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.person, size: radius);
        },
      ),
    ),
  );
}