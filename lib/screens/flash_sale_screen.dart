// flash_sale_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/flash_sale_model.dart';
import '../models/product_model.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';

class FlashSaleScreen extends StatefulWidget {
  const FlashSaleScreen({super.key});

  @override
  State<FlashSaleScreen> createState() => _FlashSaleScreenState();
}

class _FlashSaleScreenState extends State<FlashSaleScreen> {
  List<FlashSaleProduct> _flashProducts = [];
  List<FlashSaleProduct> _filteredProducts = [];
  String _selectedCategory = 'Semua';
  final List<String> _categories = ['Semua', 'Atasan', 'Bawahan', 'Sepatu', 'Aksesoris', 'Parfum'];
  
  // Cart items
  List<Map<String, dynamic>> _cartItems = [];
  
  // Timer untuk countdown
  Duration _timeRemaining = const Duration(hours: 2, minutes: 30, seconds: 0);
  late DateTime _endTime;

  @override
  void initState() {
    super.initState();
    _loadFlashProducts();
    _endTime = DateTime.now().add(const Duration(hours: 2, minutes: 30));
    _startTimer();
  }

  void _loadFlashProducts() {
    _flashProducts = [
      FlashSaleProduct(
        id: 'fs1',
        name: 'Kemeja Flanel Premium',
        imageUrl: 'https://picsum.photos/seed/fs1/300/400',
        originalPrice: 350000,
        flashPrice: 199000,
        discountPercentage: 43,
        stock: 15,
        soldCount: 85,
        timeLeft: 3600,
        category: 'Atasan',
        sizes: ['S', 'M', 'L', 'XL'],
        stockBySize: {'S': 3, 'M': 5, 'L': 4, 'XL': 3},
        description: 'Kemeja flanel premium dengan bahan katun berkualitas tinggi.',
      ),
      FlashSaleProduct(
        id: 'fs2',
        name: 'Jaket Denim Classic',
        imageUrl: 'https://picsum.photos/seed/fs2/300/400',
        originalPrice: 550000,
        flashPrice: 399000,
        discountPercentage: 27,
        stock: 8,
        soldCount: 42,
        timeLeft: 5400,
        category: 'Atasan',
        sizes: ['M', 'L', 'XL'],
        stockBySize: {'M': 3, 'L': 3, 'XL': 2},
        description: 'Jaket denim classic dengan desain timeless.',
      ),
      FlashSaleProduct(
        id: 'fs3',
        name: 'Celana Chino Stretch',
        imageUrl: 'https://picsum.photos/seed/fs3/300/400',
        originalPrice: 400000,
        flashPrice: 249000,
        discountPercentage: 38,
        stock: 12,
        soldCount: 68,
        timeLeft: 7200,
        category: 'Bawahan',
        sizes: ['M', 'L', 'XL'],
        stockBySize: {'M': 4, 'L': 5, 'XL': 3},
        description: 'Celana chino dengan bahan stretch nyaman.',
      ),
      FlashSaleProduct(
        id: 'fs4',
        name: 'Sneakers Sporty',
        imageUrl: 'https://picsum.photos/seed/fs4/300/400',
        originalPrice: 650000,
        flashPrice: 449000,
        discountPercentage: 31,
        stock: 6,
        soldCount: 54,
        timeLeft: 4800,
        category: 'Sepatu',
        sizes: ['40', '41', '42', '43'],
        stockBySize: {'40': 1, '41': 2, '42': 2, '43': 1},
        description: 'Sneakers sporty dengan sol nyaman.',
      ),
      FlashSaleProduct(
        id: 'fs5',
        name: 'Tas Ransel Urban',
        imageUrl: 'https://picsum.photos/seed/fs5/300/400',
        originalPrice: 320000,
        flashPrice: 189000,
        discountPercentage: 41,
        stock: 10,
        soldCount: 30,
        timeLeft: 9000,
        category: 'Aksesoris',
        sizes: ['One Size'],
        stockBySize: {'One Size': 10},
        description: 'Ransel urban dengan desain minimalis.',
      ),
      FlashSaleProduct(
        id: 'fs6',
        name: 'Parfum Exclusive',
        imageUrl: 'https://picsum.photos/seed/fs6/300/400',
        originalPrice: 250000,
        flashPrice: 149000,
        discountPercentage: 40,
        stock: 20,
        soldCount: 80,
        timeLeft: 3600,
        category: 'Parfum',
        sizes: ['50ml', '100ml'],
        stockBySize: {'50ml': 12, '100ml': 8},
        description: 'Parfum exclusive dengan aroma tahan lama.',
      ),
    ];
    _filteredProducts = _flashProducts;
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          final now = DateTime.now();
          if (now.isBefore(_endTime)) {
            _timeRemaining = _endTime.difference(now);
            _startTimer();
          } else {
            _timeRemaining = Duration.zero;
          }
        });
      }
    });
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  String _formatPrice(double price) {
    return price.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.'
    );
  }

  void _addToCart(FlashSaleProduct product, String size, int quantity) {
    setState(() {
      _cartItems.add({
        'id': product.id,
        'name': product.name,
        'image': product.imageUrl,
        'price': product.flashPrice,
        'originalPrice': product.originalPrice,
        'size': size,
        'quantity': quantity,
        'isFlashSale': true,
        'discountPercentage': product.discountPercentage,
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} ditambahkan ke keranjang'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        action: SnackBarAction(
          label: 'Lihat',
          textColor: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          },
        ),
      ),
    );
  }

  void _buyNow(FlashSaleProduct product, String size, int quantity) {
    final orderData = {
      'id': product.id,
      'name': product.name,
      'image': product.imageUrl,
      'price': product.flashPrice,
      'size': size,
      'quantity': quantity,
      'category': product.category,
      'isFlashSale': true,
      'originalPrice': product.originalPrice,
      'discountPercentage': product.discountPercentage,
    };
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutScreen(orderData: orderData),
      ),
    );
  }

  void _showProductDialog(FlashSaleProduct product) {
    String selectedSize = product.sizes.first;
    int quantity = 1;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        product.imageUrl,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Name
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    
                    // Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Rp ${_formatPrice(product.originalPrice)}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${product.discountPercentage.toInt()}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Rp ${_formatPrice(product.flashPrice)}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    const Divider(),
                    
                    // Size Selection
                    const Text(
                      'Pilih Ukuran',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: product.sizes.map((size) {
                        final isSelected = selectedSize == size;
                        final isOutOfStock = (product.stockBySize[size] ?? 0) == 0;
                        return GestureDetector(
                          onTap: isOutOfStock ? null : () {
                            setState(() {
                              selectedSize = size;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.orange : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected ? Colors.orange : Colors.grey[300]!,
                                width: 1.5,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  size,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.black87,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                if (isOutOfStock)
                                  Text(
                                    'Habis',
                                    style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.red,
                                    ),
                                  )
                                else if (product.stockBySize[size]! <= 3)
                                  Text(
                                    '${product.stockBySize[size]} tersisa',
                                    style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.orange,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Quantity
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Jumlah: ',
                          style: TextStyle(fontSize: 16),
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            if (quantity > 1) {
                              setState(() {
                                quantity--;
                              });
                            }
                          },
                          color: Colors.orange,
                        ),
                        Text(
                          '$quantity',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () {
                            final maxStock = product.stockBySize[selectedSize] ?? 0;
                            if (quantity < maxStock) {
                              setState(() {
                                quantity++;
                              });
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Stok tidak mencukupi'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          color: Colors.orange,
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                              _addToCart(product, selectedSize, quantity);
                            },
                            icon: const Icon(Icons.shopping_cart_outlined),
                            label: const Text('Keranjang'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.orange,
                              side: const BorderSide(color: Colors.orange),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              _buyNow(product, selectedSize, quantity);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Beli Sekarang',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    Text(
                      'Stok: ${product.stockBySize[selectedSize] ?? 0} tersisa',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.flash_on,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Flash Sale',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              if (_cartItems.isNotEmpty)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${_cartItems.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Banner Timer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.red, Colors.orange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🔥 Flash Sale',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Diskon hingga 50%!',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Berakhir dalam',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                          Text(
                            _formatTime(_timeRemaining.inSeconds),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Category Filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = category == _selectedCategory;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                        if (category == 'Semua') {
                          _filteredProducts = _flashProducts;
                        } else {
                          _filteredProducts = _flashProducts
                              .where((p) => p.category == category)
                              .toList();
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.orange : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? Colors.orange : Colors.grey[300]!,
                        ),
                        boxShadow: isSelected ? [
                          BoxShadow(
                            color: Colors.orange.withValues(alpha: 0.3),
                            blurRadius: 8,
                          ),
                        ] : null,
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[700],
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Product Grid
          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.flash_off,
                          size: 60,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Tidak ada produk Flash Sale',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = _filteredProducts[index];
                      return _buildFlashCard(product);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlashCard(FlashSaleProduct product) {
    final progress = product.soldCount / (product.soldCount + product.stock) * 100;
    
    return GestureDetector(
      onTap: () => _showProductDialog(product),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    product.imageUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Discount Badge
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${product.discountPercentage.toInt()}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Flash Badge
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.flash_on, color: Colors.white, size: 12),
                        Text(
                          'SALE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Stock Progress
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 4,
                    color: Colors.grey[200],
                    child: FractionallySizedBox(
                      widthFactor: progress / 100,
                      child: Container(
                        color: progress > 70 ? Colors.red : Colors.orange,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        'Rp ${_formatPrice(product.originalPrice)}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Rp ${_formatPrice(product.flashPrice)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${product.soldCount} terjual',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.inventory_2_outlined, size: 12, color: Colors.grey[500]),
                      const SizedBox(width: 4),
                      Text(
                        '${product.stock} tersisa',
                        style: TextStyle(
                          fontSize: 10,
                          color: product.stock <= 5 ? Colors.red : Colors.grey[500],
                          fontWeight: product.stock <= 5 ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}