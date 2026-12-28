import 'package:flutter/material.dart';

/// 应用 Logo 资源路径。
const String appLogoAsset = 'assets/logo/logo.png';

/// 应用 Logo 展示组件。
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 32,
    this.borderRadius = 8,
    this.semanticLabel,
  });

  final double size;
  final double borderRadius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        appLogoAsset,
        width: size,
        height: size,
        fit: BoxFit.cover,
        semanticLabel: semanticLabel,
        filterQuality: FilterQuality.medium,
        errorBuilder: (BuildContext context, Object error, StackTrace? stack) {
          return Container(
            width: size,
            height: size,
            color: colorScheme.primaryContainer,
            child: Icon(
              Icons.menu_book_outlined,
              size: size * 0.6,
              color: colorScheme.onPrimaryContainer,
            ),
          );
        },
      ),
    );
  }
}
