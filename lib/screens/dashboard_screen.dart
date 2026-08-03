// dashboard_screen.dart
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import '../utils/constants.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'notification_screen.dart';
import 'chat_screen.dart';
import 'track_order_screen.dart';
import 'flash_sale_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _selectedCategory = 'Semua';
  String _selectedFilter = 'Terbaru';

  final List<String> _categories = ['Semua', 'Atasan', 'Bawahan', 'Aksesoris', 'Parfum', 'Sepatu'];
  final List<String> _filters = ['Terbaru', 'Terlaris', 'Harga Rendah', 'Harga Tinggi'];

  static const Color primaryColor = Color(0xFFFF6B00);
  static const Color primaryLight = Color(0xFFFF8C38);
  static const Color bgColor = Color(0xFFF5F6FA);

  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'Koleksi Terbaru',
      'subtitle': 'Diskon hingga 50%',
      'image': 'https://picsum.photos/seed/banner1/800/400',
      'color': Colors.orange,
      'icon': Icons.flash_on,
      'badge': '🔥 HOT',
    },
    {
      'title': 'Fashion Pria',
      'subtitle': 'Tampil gaya dengan StyleMan',
      'image': 'https://picsum.photos/seed/banner2/800/400',
      'color': Colors.blue,
      'icon': Icons.style,
      'badge': '✨ NEW',
    },
    {
      'title': 'Flash Sale',
      'subtitle': 'Harga spesial hari ini',
      'image': 'https://picsum.photos/seed/banner3/800/400',
      'color': Colors.pink,
      'icon': Icons.local_offer,
      'badge': '⚡ SALE',
    },
  ];

  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Kemeja Flanel Pria',
      imageUrl: 'https://picsum.photos/seed/1/300/400',
      price: 250000,
      promoPrice: 199000,
      category: 'Atasan',
      sizes: ['S', 'M', 'L', 'XL'],
      stock: {'S': 5, 'M': 8, 'L': 3, 'XL': 2},
      isPopular: true,
      createdAt: DateTime.now(),
      rating: 4.8,
      description: 'Kemeja flanel berkualitas tinggi dengan bahan katun premium.',
    ),
    Product(
      id: '2',
      name: 'Celana Chino Pria',
      imageUrl: 'https://picsum.photos/seed/2/300/400',
      price: 350000,
      promoPrice: null,
      category: 'Bawahan',
      sizes: ['M', 'L', 'XL'],
      stock: {'M': 6, 'L': 4, 'XL': 3},
      isPopular: false,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      rating: 4.5,
      description: 'Celana chino dengan bahan stretch yang nyaman dan elegan.',
    ),
    Product(
      id: '3',
      name: 'Jaket Denim Pria',
      imageUrl: 'https://picsum.photos/seed/3/300/400',
      price: 450000,
      promoPrice: 399000,
      category: 'Atasan',
      sizes: ['S', 'M', 'L'],
      stock: {'S': 2, 'M': 5, 'L': 7},
      isPopular: true,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      rating: 4.9,
      description: 'Jaket denim classic dengan desain timeless.',
    ),
    Product(
      id: '4',
      name: 'Sepatu Sneakers',
      imageUrl: 'https://picsum.photos/seed/4/300/400',
      price: 550000,
      promoPrice: 499000,
      category: 'Sepatu',
      sizes: ['40', '41', '42', '43'],
      stock: {'40': 4, '41': 6, '42': 8, '43': 3},
      isPopular: true,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      rating: 4.7,
      description: 'Sneakers casual dengan desain modern dan sol yang nyaman.',
    ),
    Product(
      id: '5',
      name: 'Tas Ransel Pria',
      imageUrl: 'https://picsum.photos/seed/5/300/400',
      price: 300000,
      promoPrice: 249000,
      category: 'Aksesoris',
      sizes: ['One Size'],
      stock: {'One Size': 10},
      isPopular: false,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      rating: 4.3,
      description: 'Ransel stylish dengan banyak kompartemen.',
    ),
    Product(
      id: '6',
      name: 'Parfum Pria Premium',
      imageUrl: 'https://picsum.photos/seed/6/300/400',
      price: 200000,
      promoPrice: null,
      category: 'Parfum',
      sizes: ['50ml', '100ml'],
      stock: {'50ml': 8, '100ml': 5},
      isPopular: true,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      rating: 4.6,
      description: 'Parfum premium dengan aroma yang tahan lama.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), _autoSlide);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _autoSlide() {
    if (!mounted) return;
    if (_pageController.hasClients) {
      final nextPage = (_currentPage + 1) % _banners.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  List<Product> get _filteredProducts {
    var filtered = _products;

    if (_selectedCategory != 'Semua') {
      filtered = filtered.where((p) => p.category == _selectedCategory).toList();
    }

    filtered = List<Product>.from(filtered);
    switch (_selectedFilter) {
      case 'Terbaru':
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'Terlaris':
        filtered = filtered.where((p) => p.isPopular).toList();
        break;
      case 'Harga Rendah':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Harga Tinggi':
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      extendBody: true,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader()),
          SliverToBoxAdapter(child: _buildBanner()),
          SliverToBoxAdapter(child: _buildCategorySection()),
          SliverToBoxAdapter(child: _buildFilterAndCount()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 90),
            sliver: _filteredProducts.isEmpty
                ? SliverToBoxAdapter(child: _buildEmptyState())
                : SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.68,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = _filteredProducts[index];
                        return ProductCard(
                          product: product,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(product: product),
                              ),
                            );
                          },
                        );
                      },
                      childCount: _filteredProducts.length,
                    ),
                  ),
          ),
        ],
      ),
      bottomNavigationBar: _buildFloatingNavBar(),
    );
  }

  // ---------------- HEADER ----------------
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 14, offset: Offset(0, 6)),
        ],
      ),
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 8, bottom: 14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primaryColor, primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(color: primaryColor.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: const Icon(Icons.shopping_bag_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'StyleMan',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF2D2D2D), letterSpacing: 0.3),
                ),
                Text(
                  'Fashion Pria Modern',
                  style: TextStyle(fontSize: 10.5, color: Colors.grey, letterSpacing: 0.3),
                ),
              ],
            ),
            const Spacer(),
            _headerIconButton(
              icon: Icons.flash_on,
              gradient: const [Colors.red, Colors.orange],
              iconColor: Colors.white,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FlashSaleScreen())),
            ),
            const SizedBox(width: 8),
            _headerIconButton(
              icon: Icons.notifications_rounded,
              bgColor: Colors.grey.shade100,
              iconColor: const Color(0xFF2D2D2D),
              showDot: true,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationScreen())),
            ),
            const SizedBox(width: 8),
            _headerIconButton(
              icon: Icons.chat_bubble_rounded,
              bgColor: Colors.grey.shade100,
              iconColor: const Color(0xFF2D2D2D),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerIconButton({
    required IconData icon,
    required Color iconColor,
    List<Color>? gradient,
    Color? bgColor,
    bool showDot = false,
    required VoidCallback onTap,
  }) {
    final button = Container(
      decoration: BoxDecoration(
        gradient: gradient != null
            ? LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight)
            : null,
        color: gradient == null ? bgColor : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        icon: Icon(icon, color: iconColor, size: 21),
        onPressed: onTap,
      ),
    );
    if (!showDot) return button;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        button,
        Positioned(
          right: 7,
          top: 7,
          child: Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- BANNER ----------------
  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.26,
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
                Future.delayed(const Duration(seconds: 4), _autoSlide);
              },
              itemCount: _banners.length,
              itemBuilder: (context, index) {
                final banner = _banners[index];
                return AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    double scale = 1.0;
                    if (_pageController.position.haveDimensions) {
                      final page = _pageController.page ?? _currentPage.toDouble();
                      scale = (1 - ((page - index).abs() * 0.06)).clamp(0.94, 1.0);
                    }
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      image: DecorationImage(image: NetworkImage(banner['image']), fit: BoxFit.cover),
                      boxShadow: [
                        BoxShadow(
                          color: (banner['color'] as Color).withValues(alpha: 0.35),
                          blurRadius: 18,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.75),
                            Colors.black.withValues(alpha: 0.25),
                            Colors.black.withValues(alpha: 0.05),
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [banner['color'], (banner['color'] as Color).withValues(alpha: 0.7)]),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(color: (banner['color'] as Color).withValues(alpha: 0.4), blurRadius: 10, offset: const Offset(0, 3)),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(banner['icon'], color: Colors.white, size: 12),
                                  const SizedBox(width: 4),
                                  Text(banner['badge'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              banner['title'],
                              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, shadows: [Shadow(color: Colors.black38, blurRadius: 8)]),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              banner['subtitle'],
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.92), fontSize: 13, fontWeight: FontWeight.w500, shadows: const [Shadow(color: Colors.black26, blurRadius: 4)]),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 3))],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('Lihat Detail', style: TextStyle(color: banner['color'], fontWeight: FontWeight.bold, fontSize: 11.5)),
                                  const SizedBox(width: 4),
                                  Icon(Icons.arrow_forward_rounded, color: banner['color'], size: 14),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            Positioned(
              bottom: 6,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _banners.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 26 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.white : Colors.white.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(3),
                      boxShadow: _currentPage == index
                          ? [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 4)]
                          : null,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- CATEGORY ----------------
  Widget _buildCategorySection() {
    final icons = ['🔥', '👕', '👖', '⌚', '🧴', '👟'];
    final colors = [primaryColor, Colors.blue, Colors.green, Colors.purple, Colors.pink, Colors.teal];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, 10),
          child: Text('Kategori Produk', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: Color(0xFF2D2D2D))),
        ),
        SizedBox(
          height: 84,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = category == _selectedCategory;
              final color = colors[index % colors.length];

              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = category),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 68,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: isSelected ? 58 : 52,
                        height: isSelected ? 58 : 52,
                        decoration: BoxDecoration(
                          gradient: isSelected
                              ? LinearGradient(colors: [color, color.withValues(alpha: 0.7)], begin: Alignment.topLeft, end: Alignment.bottomRight)
                              : null,
                          color: isSelected ? null : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade200, width: 1.2),
                          boxShadow: [
                            BoxShadow(
                              color: isSelected ? color.withValues(alpha: 0.35) : Colors.grey.withValues(alpha: 0.08),
                              blurRadius: isSelected ? 14 : 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(child: Text(icons[index], style: TextStyle(fontSize: isSelected ? 24 : 20))),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        category,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isSelected ? color : Colors.grey[600],
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ---------------- FILTER + COUNT ----------------
  Widget _buildFilterAndCount() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Rekomendasi Untukmu', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: Color(0xFF2D2D2D))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFFFFF5EC), borderRadius: BorderRadius.circular(10)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.grid_view_rounded, color: primaryColor, size: 14),
                    const SizedBox(width: 4),
                    Text('${_filteredProducts.length} Produk', style: const TextStyle(fontSize: 11.5, color: primaryColor, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = filter == _selectedFilter;
                final icon = filter == 'Terbaru'
                    ? Icons.access_time_rounded
                    : filter == 'Terlaris'
                        ? Icons.trending_up_rounded
                        : filter == 'Harga Rendah'
                            ? Icons.arrow_upward_rounded
                            : Icons.arrow_downward_rounded;

                return GestureDetector(
                  onTap: () => setState(() => _selectedFilter = filter),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                    decoration: BoxDecoration(
                      gradient: isSelected ? const LinearGradient(colors: [primaryColor, primaryLight]) : null,
                      color: isSelected ? null : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: isSelected ? primaryColor.withValues(alpha: 0.3) : Colors.grey.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 14, color: isSelected ? Colors.white : Colors.grey[500]),
                        const SizedBox(width: 5),
                        Text(
                          filter,
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        children: [
          Icon(Icons.search_off_rounded, size: 56, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          Text('Produk tidak ditemukan', style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }

  // ---------------- FLOATING BOTTOM NAV ----------------
  Widget _buildFloatingNavBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 12),
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home_rounded, 'Beranda', true),
            _buildNavItem(Icons.local_shipping_rounded, 'Lacak', false),
            _buildNavItem(Icons.shopping_cart_rounded, 'Keranjang', false),
            _buildNavItem(Icons.person_rounded, 'Profil', false),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return GestureDetector(
      onTap: () {
        if (label == 'Beranda') {
          // Already on dashboard
        } else if (label == 'Lacak') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const TrackOrderScreen()));
        } else if (label == 'Keranjang') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
        } else if (label == 'Profil') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
        }
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          gradient: isActive ? const LinearGradient(colors: [primaryColor, primaryLight]) : null,
          borderRadius: BorderRadius.circular(18),
          boxShadow: isActive
              ? [BoxShadow(color: primaryColor.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4))]
              : null,
        ),
        child: isActive
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.white, size: 20),
                  const SizedBox(width: 6),
                  Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11.5)),
                ],
              )
            : Icon(icon, color: Colors.grey.shade400, size: 24),
      ),
    );
  }
}