// flash_sale_model.dart
class FlashSaleProduct {
  final String id;
  final String name;
  final String imageUrl;
  final double originalPrice;
  final double flashPrice;
  final double discountPercentage;
  final int stock;
  final int soldCount;
  final int timeLeft; // dalam detik
  final String category;
  final List<String> sizes;
  final Map<String, int> stockBySize;
  final String? description;

  FlashSaleProduct({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.originalPrice,
    required this.flashPrice,
    required this.discountPercentage,
    required this.stock,
    required this.soldCount,
    required this.timeLeft,
    required this.category,
    required this.sizes,
    required this.stockBySize,
    this.description,
  });

  bool get isAvailable => stock > 0;
  double get savings => originalPrice - flashPrice;

  factory FlashSaleProduct.fromJson(Map<String, dynamic> json) {
    return FlashSaleProduct(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      originalPrice: (json['originalPrice'] ?? 0).toDouble(),
      flashPrice: (json['flashPrice'] ?? 0).toDouble(),
      discountPercentage: (json['discountPercentage'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      soldCount: json['soldCount'] ?? 0,
      timeLeft: json['timeLeft'] ?? 3600,
      category: json['category'] ?? '',
      sizes: List<String>.from(json['sizes'] ?? []),
      stockBySize: Map<String, int>.from(json['stockBySize'] ?? {}),
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'originalPrice': originalPrice,
      'flashPrice': flashPrice,
      'discountPercentage': discountPercentage,
      'stock': stock,
      'soldCount': soldCount,
      'timeLeft': timeLeft,
      'category': category,
      'sizes': sizes,
      'stockBySize': stockBySize,
      'description': description,
    };
  }

  FlashSaleProduct copyWith({
    String? id,
    String? name,
    String? imageUrl,
    double? originalPrice,
    double? flashPrice,
    double? discountPercentage,
    int? stock,
    int? soldCount,
    int? timeLeft,
    String? category,
    List<String>? sizes,
    Map<String, int>? stockBySize,
    String? description,
  }) {
    return FlashSaleProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      originalPrice: originalPrice ?? this.originalPrice,
      flashPrice: flashPrice ?? this.flashPrice,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      stock: stock ?? this.stock,
      soldCount: soldCount ?? this.soldCount,
      timeLeft: timeLeft ?? this.timeLeft,
      category: category ?? this.category,
      sizes: sizes ?? this.sizes,
      stockBySize: stockBySize ?? this.stockBySize,
      description: description ?? this.description,
    );
  }
}

class FlashSaleSession {
  final String id;
  final String title;
  final String subtitle;
  final DateTime startTime;
  final DateTime endTime;
  final List<FlashSaleProduct> products;
  final bool isActive;

  FlashSaleSession({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.startTime,
    required this.endTime,
    required this.products,
    this.isActive = true,
  });

  bool get isOngoing => DateTime.now().isAfter(startTime) && DateTime.now().isBefore(endTime);
  bool get isUpcoming => DateTime.now().isBefore(startTime);
  bool get isEnded => DateTime.now().isAfter(endTime);

  Duration get timeRemaining {
    if (isEnded) return Duration.zero;
    if (isUpcoming) return startTime.difference(DateTime.now());
    return endTime.difference(DateTime.now());
  }

  factory FlashSaleSession.fromJson(Map<String, dynamic> json) {
    return FlashSaleSession(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      startTime: DateTime.parse(json['startTime'] ?? DateTime.now().toIso8601String()),
      endTime: DateTime.parse(json['endTime'] ?? DateTime.now().add(const Duration(hours: 24)).toIso8601String()),
      products: (json['products'] as List?)
          ?.map((e) => FlashSaleProduct.fromJson(e))
          .toList() ?? [],
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'products': products.map((e) => e.toJson()).toList(),
      'isActive': isActive,
    };
  }
}