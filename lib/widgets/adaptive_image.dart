import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AdaptiveImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool useCache;
  final bool optimizeImgBB;

  const AdaptiveImage({
    Key? key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.backgroundColor,
    this.placeholder,
    this.errorWidget,
    this.useCache = true,
    this.optimizeImgBB = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Vérifier si l'image est une URL réseau ou un asset local
    final isNetworkImage = imageUrl.startsWith('http');

    Widget imageWidget;

    if (isNetworkImage) {
      // Optimiser l'URL ImgBB si nécessaire
      final optimizedUrl = _getOptimizedUrl(imageUrl);

      if (useCache) {
        // Utiliser CachedNetworkImage pour le cache
        imageWidget = CachedNetworkImage(
          imageUrl: optimizedUrl,
          width: width,
          height: height,
          fit: fit,
          placeholder: (context, url) =>
              placeholder ?? Center(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) =>
              errorWidget ??
              Container(
                width: width,
                height: height,
                color: Colors.grey[200],
                child: Icon(Icons.error_outline, color: Colors.red),
              ),
          // Options de cache
          cacheKey: _generateCacheKey(optimizedUrl),
          maxWidthDiskCache: 1920,
          maxHeightDiskCache: 1080,
        );
      } else {
        // Utiliser Image.network standard
        imageWidget = Image.network(
          optimizedUrl,
          width: width,
          height: height,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return placeholder ??
                Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
          },
          errorBuilder: (context, error, stackTrace) {
            return errorWidget ??
                Container(
                  width: width,
                  height: height,
                  color: Colors.grey[200],
                  child: Icon(Icons.error_outline, color: Colors.red),
                );
          },
        );
      }
    } else {
      imageWidget = Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ??
              Container(
                width: width,
                height: height,
                color: Colors.grey[200],
                child: Icon(Icons.error_outline, color: Colors.red),
              );
        },
      );
    }

    // Appliquer le fond coloré si spécifié
    if (backgroundColor != null) {
      imageWidget = Container(color: backgroundColor, child: imageWidget);
    }

    // Appliquer les coins arrondis si spécifiés
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: imageWidget);
    }

    return imageWidget;
  }

  /// Optimiser l'URL pour ImgBB
  String _getOptimizedUrl(String url) {
    if (!optimizeImgBB) return url;

    // Si c'est une URL ImgBB, optimiser
    if (url.contains('i.ibb.co')) {
      // Ajouter des paramètres d'optimisation selon la taille
      final baseUrl = url.split('?').first;
      final params = <String>[];

      // Optimisation selon la taille demandée
      if (width != null && width! < 300) {
        params.add('size=small');
      } else if (width != null && width! < 800) {
        params.add('size=medium');
      }

      // Qualité optimisée
      params.add('quality=85');

      if (params.isNotEmpty) {
        return '$baseUrl?${params.join('&')}';
      }
    }

    return url;
  }

  /// Générer une clé de cache déterministe pour éviter l'invalidation inutile
  String _generateCacheKey(String url) {
    final sanitized = url.split('?').first;
    final w = width?.toStringAsFixed(0) ?? 'auto';
    final h = height?.toStringAsFixed(0) ?? 'auto';
    return '${sanitized}_w${w}_h${h}_${fit.name}';
  }
}

class AspectRatioImage extends StatelessWidget {
  final String imageUrl;
  final double aspectRatio;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool useCache;
  final bool optimizeImgBB;

  const AspectRatioImage({
    Key? key,
    required this.imageUrl,
    this.aspectRatio = 16 / 9,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.backgroundColor,
    this.placeholder,
    this.errorWidget,
    this.useCache = true,
    this.optimizeImgBB = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: AdaptiveImage(
        imageUrl: imageUrl,
        fit: fit,
        borderRadius: borderRadius,
        backgroundColor: backgroundColor,
        placeholder: placeholder,
        errorWidget: errorWidget,
        useCache: useCache,
        optimizeImgBB: optimizeImgBB,
      ),
    );
  }
}

/// Widget spécialisé pour les images ImgBB avec gestion intelligente
class ImgBBImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool useCache;

  const ImgBBImage({
    Key? key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.backgroundColor,
    this.placeholder,
    this.errorWidget,
    this.useCache = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius,
      backgroundColor: backgroundColor,
      placeholder: placeholder,
      errorWidget: errorWidget,
      useCache: useCache,
      optimizeImgBB: true, // Toujours optimiser pour ImgBB
    );
  }
}

/// Widget pour les images avec fallback intelligent
class SmartImage extends StatelessWidget {
  final String? primaryImageUrl;
  final String? fallbackImageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Widget? placeholder;
  final Widget? errorWidget;

  const SmartImage({
    Key? key,
    this.primaryImageUrl,
    this.fallbackImageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.backgroundColor,
    this.placeholder,
    this.errorWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final imageUrl = primaryImageUrl ?? fallbackImageUrl ?? '';

    if (imageUrl.isEmpty) {
      return errorWidget ??
          Container(
            width: width,
            height: height,
            color: Colors.grey[200],
            child: Icon(Icons.image_not_supported, color: Colors.grey[400]),
          );
    }

    return AdaptiveImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius,
      backgroundColor: backgroundColor,
      placeholder: placeholder,
      errorWidget: errorWidget,
      useCache: true,
      optimizeImgBB: true,
    );
  }
}
