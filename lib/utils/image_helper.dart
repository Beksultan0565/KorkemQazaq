import 'package:flutter/material.dart';

class ImageHelper {
  // Базовый путь к локальным изображениям
  static const String _basePath = 'lib/assets/images/';

  // Placeholder изображение
  static const String placeholder = '${_basePath}placeholder.jpg';

  // Карта локальных изображений
  static const Map<String, String> localImages = {
    // Главная страница
    'burabay': '${_basePath}burabay.jpg',
    'almaty': '${_basePath}almaty.jpg',
    'sharyn': '${_basePath}sharyn.jpg',

    // Западный Казахстан
    'kaspiy': '${_basePath}kaspiy.jpg',
    'shagan': '${_basePath}shagan.jpg',
    'usturt': '${_basePath}usturt.jpg',

    // Восточный Казахстан
    'belukha': '${_basePath}belukha.jpg',
    'rahman': '${_basePath}rahman.jpg',
    'markakol': '${_basePath}markakol.jpg',

    // Южный Казахстан
    'yasawi': '${_basePath}yasawi.jpg',
    'arys': '${_basePath}arys.jpg',
    'otrar': '${_basePath}otrar.jpg',

    // Северный Казахстан
    'zerendi': '${_basePath}zerendi.jpg',
    'imantau': '${_basePath}imantau.jpg',

    // Центральный Казахстан
    'karkaraly': '${_basePath}karkaraly.jpg',
    'ulytau': '${_basePath}ulytau.jpg',
    'bayanaul': '${_basePath}bayanaul.jpg',
  };

  // Получить путь к изображению
  static String getImagePath(String key) {
    return localImages[key] ?? placeholder;
  }

  // Проверить существование локального файла
  static bool hasLocalImage(String key) {
    return localImages.containsKey(key);
  }

  // Виджет для отображения изображения с fallback
  static Widget buildImage({
    required String imagePath,
    String? fallbackUrl,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Color? errorIconColor,
  }) {
    // Если это локальный путь
    if (imagePath.startsWith('lib/assets/')) {
      return Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          // Если локальное изображение не найдено, пробуем URL
          if (fallbackUrl != null && fallbackUrl.isNotEmpty) {
            return Image.network(
              fallbackUrl,
              width: width,
              height: height,
              fit: fit,
              errorBuilder: (context, error, stackTrace) {
                return _buildErrorWidget(width, height, errorIconColor);
              },
            );
          }
          return _buildErrorWidget(width, height, errorIconColor);
        },
      );
    }

    // Если это URL
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: width,
            height: height,
            color: Colors.grey[200],
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorWidget(width, height, errorIconColor);
        },
      );
    }

    // Fallback для неизвестного формата
    return _buildErrorWidget(width, height, errorIconColor);
  }

  static Widget _buildErrorWidget(
    double? width,
    double? height,
    Color? iconColor,
  ) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 50,
          color: iconColor ?? Colors.grey[600],
        ),
      ),
    );
  }
}
