import 'package:flutter/material.dart';
import 'dart:io';
import '../constants/app_images.dart';

class PremiumImage extends StatelessWidget {
  final String? imageUrl;
  final String? fileImagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final bool isCircular;
  final Widget? placeholder;

  const PremiumImage({
    super.key,
    this.imageUrl,
    this.fileImagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.backgroundColor,
    this.isCircular = false,
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    
    if (fileImagePath != null && fileImagePath!.isNotEmpty) {
      // 1. Handle File Images
      imageWidget = Image.file(
        File(fileImagePath!),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    } else if (imageUrl == null || imageUrl!.isEmpty) {
      // 2. Handle null or empty URL
      return _buildPlaceholder();
    } else if (imageUrl!.startsWith('http') || imageUrl!.startsWith('https')) {
      // 3. Handle Network Images
      imageWidget = Image.network(
        imageUrl!,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                  : null,
              strokeWidth: 2,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    } else {
      // 4. Handle Asset Images
      final String path = (imageUrl!.startsWith('assets/') || imageUrl!.contains('assets/')) 
          ? imageUrl! 
          : AppImages.appLogo;

      imageWidget = Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    }

    final effectiveBorderRadius = isCircular 
        ? BorderRadius.circular(width != null ? width! / 2 : 1000) 
        : (borderRadius ?? BorderRadius.circular(12));

    // Wrap with styling
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.grey[100],
        borderRadius: effectiveBorderRadius,
        shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: ClipRRect(
        borderRadius: effectiveBorderRadius,
        child: imageWidget,
      ),
    );
  }

  Widget _buildPlaceholder() {
    if (placeholder != null) return placeholder!;

    return Image.asset(
      AppImages.appLogo,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _buildErrorStub(),
    );
  }

  Widget _buildErrorStub() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: isCircular ? null : (borderRadius ?? BorderRadius.circular(12)),
        shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 28),
          SizedBox(height: 4),
          Text(
            "Image Error",
            style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class CommonNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;

  const CommonNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imageUrl.startsWith('http')
          ? Image.network(
              imageUrl,
              width: width,
              height: height,
              fit: fit,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: width,
                  height: height,
                  color: Colors.grey[100],
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF9333EA)),
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: width,
                  height: height,
                  color: Colors.grey[100],
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: Colors.grey,
                    size: 24,
                  ),
                );
              },
            )
          : Image.asset(
              imageUrl,
              width: width,
              height: height,
              fit: fit,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: width,
                  height: height,
                  color: Colors.grey[100],
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: Colors.grey,
                    size: 24,
                  ),
                );
              },
            ),
    );
  }
}
