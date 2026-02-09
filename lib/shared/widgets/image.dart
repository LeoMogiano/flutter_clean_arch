// Safe to ignore unused_field warning.
// ignore_for_file: avoid_positional_boolean_parameters

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppAdaptiveImage extends StatelessWidget {
  const AppAdaptiveImage(
    this.path, {
    super.key,
    this.imageKey,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.colorFilter,
    this.errorBuilder,
    this.placeholderBuilder,
    this.onImageLoaded,
  });

  final String path;
  final Key? imageKey;
  final double? width;
  final double? height;
  final BoxFit fit;
  final ColorFilter? colorFilter;
  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;
  final Widget Function(BuildContext)? placeholderBuilder;
  final VoidCallback? onImageLoaded;

  bool get _isNetwork => path.startsWith('http');
  bool get _isSvg => path.toLowerCase().endsWith('.svg');

  static Widget defaultPlaceholder(BuildContext context) => const Center(
    child: SizedBox(
      width: 24,
      height: 24,
      child: CircularProgressIndicator(strokeWidth: 2),
    ),
  );

  static Widget defaultError({
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) => Container(
    width: width,
    height: height,
    color: Colors.grey[300],
    child: const Icon(Icons.error, color: Colors.grey),
  );

  static Widget fadeInFrameBuilder(
    BuildContext context,
    Widget child,
    int? frame,
    bool wasSynchronouslyLoaded,
    Widget Function(BuildContext)? placeholderBuilder,
    VoidCallback? onImageLoaded,
  ) {
    if (wasSynchronouslyLoaded) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onImageLoaded?.call();
      });
      return child;
    }

    if (frame == null) {
      return placeholderBuilder?.call(context) ?? defaultPlaceholder(context);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      onImageLoaded?.call();
    });

    return AnimatedOpacity(
      opacity: 1,
      duration: const Duration(milliseconds: 300),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final keyToUse = imageKey ?? ValueKey(path);
    final cacheKey = keyToUse is ValueKey ? keyToUse.value.toString() : null;

    if (_isSvg) return _buildSvgImage(keyToUse);
    if (_isNetwork) return _buildNetworkImage(keyToUse, cacheKey);
    return _buildAssetImage(keyToUse);
  }

  Widget _buildSvgImage(Key keyToUse) {
    final svg = _isNetwork
        ? SvgPicture.network(
            path,
            key: keyToUse,
            width: width,
            height: height,
            fit: fit,
            colorFilter: colorFilter,
            placeholderBuilder: placeholderBuilder ?? defaultPlaceholder,
          )
        : SvgPicture.asset(
            path,
            key: keyToUse,
            width: width,
            height: height,
            fit: fit,
            colorFilter: colorFilter,
            placeholderBuilder: placeholderBuilder ?? defaultPlaceholder,
          );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      onImageLoaded?.call();
    });

    return svg;
  }

  Widget _buildNetworkImage(Key keyToUse, String? cacheKey) {
    return CachedNetworkImage(
      imageUrl: path,
      key: keyToUse,
      cacheKey: cacheKey,
      width: width,
      height: height,
      maxWidthDiskCache: width != null ? (width! * 3).toInt() : null,
      maxHeightDiskCache: height != null ? (height! * 3).toInt() : null,
      fit: fit,
      placeholder: (context, url) =>
          placeholderBuilder?.call(context) ?? defaultPlaceholder(context),
      errorWidget: (context, url, error) =>
          errorBuilder?.call(context, error, StackTrace.current) ??
          defaultError(width: width, height: height, fit: fit),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 100),
      imageBuilder: (context, imageProvider) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          onImageLoaded?.call();
        });
        return Image(
          image: imageProvider,
          width: width,
          height: height,
          fit: fit,
        );
      },
    );
  }

  Widget _buildAssetImage(Key keyToUse) {
    return Image.asset(
      path,
      key: keyToUse,
      width: width,
      height: height,
      cacheWidth: width != null ? (width! * 3).toInt() : null,
      cacheHeight: height != null ? (height! * 3).toInt() : null,
      fit: fit,
      errorBuilder:
          errorBuilder ??
          (context, error, _) => defaultError(width: width, height: height, fit: fit),
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) => fadeInFrameBuilder(
        context,
        child,
        frame,
        wasSynchronouslyLoaded,
        placeholderBuilder,
        onImageLoaded,
      ),
    );
  }
}
