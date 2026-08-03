class Product {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double? promoPrice;
  final String category;
  final List<String> sizes;
  final Map<String, int> stock;
  final bool isPopular;
  final DateTime createdAt;
  final double rating;
  final int soldCount;
  final String? description;

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.promoPrice,
    required this.category,
    required this.sizes,
    required this.stock,
    this.isPopular = false,
    required this.createdAt,
    this.rating = 4.5,
    this.soldCount = 0,
    this.description,
  });

  bool get hasPromo => promoPrice != null && promoPrice! < price;
  
  double get discountPercentage => hasPromo 
      ? ((price - promoPrice!) / price * 100).roundToDouble() 
      : 0;
  
  int get totalStock => stock.values.reduce((a, b) => a + b);
  
  bool get isAvailable => totalStock > 0;
  
  bool isSizeAvailable(String size) => stock[size] != null && stock[size]! > 0;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      promoPrice: json['promoPrice']?.toDouble(),
      category: json['category'] ?? '',
      sizes: List<String>.from(json['sizes'] ?? []),
      stock: Map<String, int>.from(json['stock'] ?? {}),
      isPopular: json['isPopular'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      rating: (json['rating'] ?? 4.5).toDouble(),
      soldCount: json['soldCount'] ?? 0,
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'price': price,
      'promoPrice': promoPrice,
      'category': category,
      'sizes': sizes,
      'stock': stock,
      'isPopular': isPopular,
      'createdAt': createdAt.toIso8601String(),
      'rating': rating,
      'soldCount': soldCount,
      'description': description,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? imageUrl,
    double? price,
    double? promoPrice,
    String? category,
    List<String>? sizes,
    Map<String, int>? stock,
    bool? isPopular,
    DateTime? createdAt,
    double? rating,
    int? soldCount,
    String? description,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      promoPrice: promoPrice ?? this.promoPrice,
      category: category ?? this.category,
      sizes: sizes ?? this.sizes,
      stock: stock ?? this.stock,
      isPopular: isPopular ?? this.isPopular,
      createdAt: createdAt ?? this.createdAt,
      rating: rating ?? this.rating,
      soldCount: soldCount ?? this.soldCount,
      description: description ?? this.description,
    );
  }

  String getFormattedPrice() {
    return 'Rp ${price.toStringAsFixed(0)}';
  }

  String getFormattedPromoPrice() {
    return promoPrice != null ? 'Rp ${promoPrice!.toStringAsFixed(0)}' : '';
  }

  String getPriceRange() {
    if (hasPromo) {
      return 'Rp ${promoPrice!.toStringAsFixed(0)} - Rp ${price.toStringAsFixed(0)}';
    }
    return getFormattedPrice();
  }

  String getCategoryIcon() {
    switch (category.toLowerCase()) {
      case 'atasan':
        return '👕';
      case 'bawahan':
        return '👖';
      case 'sepatu':
        return '👟';
      case 'aksesoris':
        return '⌚';
      case 'parfum':
        return '🧴';
      default:
        return '🛍️';
    }
  }
}

class ProductCategory {
  final String name;
  final String icon;
  final int count;

  ProductCategory({
    required this.name,
    required this.icon,
    this.count = 0,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) {
    return ProductCategory(
      name: json['name'] ?? '',
      icon: json['icon'] ?? '🛍️',
      count: json['count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'icon': icon,
      'count': count,
    };
  }
}

class ProductReview {
  final String id;
  final String userId;
  final String userName;
  final String? userImage;
  final double rating;
  final String comment;
  final DateTime createdAt;
  final List<String>? images;

  ProductReview({
    required this.id,
    required this.userId,
    required this.userName,
    this.userImage,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.images,
  });

  factory ProductReview.fromJson(Map<String, dynamic> json) {
    return ProductReview(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'],
      rating: (json['rating'] ?? 5).toDouble(),
      comment: json['comment'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      images: json['images'] != null ? List<String>.from(json['images']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
      'images': images,
    };
  }
}