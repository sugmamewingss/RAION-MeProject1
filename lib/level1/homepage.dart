import 'package:flutter/material.dart';
import 'product_model.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Product data list – shared reference so love state syncs with detail page
  final List<Product> products = [
    Product(
      title: 'Berries',
      description:
          'Berries is a sweet fruit with red color. Rich in antioxidants and vitamins, perfect for healthy snacking.',
      rating: 4.5,
      reviewCount: 672,
      imageUrl:
          'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=400&q=80',
    ),
    Product(
      title: 'Tulsi',
      description:
          'Leaf of berries is very green. Tulsi is known for its medicinal properties and aromatic flavor.',
      rating: 4.9,
      reviewCount: 324,
      imageUrl:
          'https://images.unsplash.com/photo-1628556270448-4d4e4148e1b1?w=400&q=80',
    ),
    Product(
      title: 'Milk',
      description:
          'Fresh organic milk from local farms. Rich in calcium and essential nutrients for daily health.',
      rating: 4.5,
      reviewCount: 672,
      imageUrl:
          'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=400&q=80',
    ),
    Product(
      title: 'Watermelon',
      description:
          'Sweet and refreshing watermelon, perfect for hot summer days. Rich in vitamins A and C.',
      rating: 4.8,
      reviewCount: 518,
      imageUrl:
          'https://images.unsplash.com/photo-1589984662646-e7b2e4962f18?w=400&q=80',
    ),
  ];

  // Category data
  final List<Map<String, dynamic>> categories = [
    {'title': 'Fruits', 'icon': '🍎'},
    {'title': 'Grains', 'icon': '🌾'},
    {'title': 'Herbs', 'icon': '🌿'},
    {'title': 'Vegetables', 'icon': '🥬'},
    {'title': 'Dairy', 'icon': '🥛'},
  ];

  // Banner data
  final List<Map<String, dynamic>> banners = [
    {
      'title1': 'Are you a',
      'badge': 'Farmer ?',
      'subtitle': 'Sell your\nProducts here',
      'gradientStart': const Color(0xFFFFF8E1),
      'gradientEnd': const Color(0xFFE8F5E9),
      'badgeColor': const Color(0xFF2E7D32),
      'subtitleColor': const Color(0xFFE65100),
      'imageUrl': 'https://images.unsplash.com/photo-1574943320219-553eb213f72d?w=300&q=80',
    },
    {
      'title1': 'Fresh from',
      'badge': 'Farm 🌱',
      'subtitle': 'Organic produce\ndelivered daily',
      'gradientStart': const Color(0xFFE8F5E9),
      'gradientEnd': const Color(0xFFE3F2FD),
      'badgeColor': const Color(0xFF1B5E20),
      'subtitleColor': const Color(0xFF1565C0),
      'imageUrl': 'https://images.unsplash.com/photo-1464226184884-fa280b87c399?w=300&q=80',
    },
    {
      'title1': 'Get up to',
      'badge': '30% Off',
      'subtitle': 'On your first\norder today!',
      'gradientStart': const Color(0xFFFCE4EC),
      'gradientEnd': const Color(0xFFFFF8E1),
      'badgeColor': const Color(0xFFC62828),
      'subtitleColor': const Color(0xFFE65100),
      'imageUrl': 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=300&q=80',
    },
    {
      'title1': 'Join our',
      'badge': 'Community',
      'subtitle': 'Share recipes\n& grow together',
      'gradientStart': const Color(0xFFE3F2FD),
      'gradientEnd': const Color(0xFFEDE7F6),
      'badgeColor': const Color(0xFF4527A0),
      'subtitleColor': const Color(0xFF283593),
      'imageUrl': 'https://images.unsplash.com/photo-1556801712-76c8eb07bbc9?w=300&q=80',
    },
  ];

  // Banner page controller
  final PageController _bannerController = PageController();
  int _currentBannerPage = 0;

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  void _navigateToDetail(Product product) async {
    // Push to detail page and rebuild on pop so love state is reflected
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(product: product),
      ),
    );
    // Refresh state when returning from detail page
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Explore',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 28,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.notifications_none,
                            color: Colors.grey[700], size: 26),
                        const SizedBox(width: 16),
                        Icon(Icons.shopping_cart_outlined,
                            color: Colors.grey[700], size: 26),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search..',
                    hintStyle: TextStyle(
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon:
                        const Icon(Icons.search, color: Colors.black54),
                    fillColor: Colors.grey[100],
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),

                const SizedBox(height: 20),

                // Swipeable Banner
                SizedBox(
                  height: 140,
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _bannerController,
                        itemCount: banners.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentBannerPage = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          final banner = banners[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  banner['gradientStart'] as Color,
                                  banner['gradientEnd'] as Color,
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                // Text content on left
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          banner['title1'] as String,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF333333),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 3),
                                          decoration: BoxDecoration(
                                            color:
                                                banner['badgeColor'] as Color,
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            banner['badge'] as String,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          banner['subtitle'] as String,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: banner['subtitleColor']
                                                as Color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Image on right
                                Expanded(
                                  flex: 2,
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(16),
                                      bottomRight: Radius.circular(16),
                                    ),
                                    child: Image.network(
                                      banner['imageUrl'] as String,
                                      height: 140,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              const SizedBox(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      // Dynamic dot indicators
                      Positioned(
                        bottom: 10,
                        left: 20,
                        child: Row(
                          children: List.generate(
                            banners.length,
                            (index) => _buildDot(index == _currentBannerPage),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Categories header
                const Text(
                  'Categories',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),

                const SizedBox(height: 12),

                // Categories Horizontal Scroll
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((cat) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: CategoryCard(
                          title: cat['title'],
                          emoji: cat['icon'],
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),

                // Browse Products header
                const Text(
                  'Browse Products',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),

                const SizedBox(height: 12),

                // Product grid – rows of 2
                for (int i = 0; i < products.length; i += 2)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ProductCard(
                            product: products[i],
                            onTap: () => _navigateToDetail(products[i]),
                            onFavoriteToggle: () {
                              setState(() {
                                products[i].isFavorite =
                                    !products[i].isFavorite;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        if (i + 1 < products.length)
                          Expanded(
                            child: ProductCard(
                              product: products[i + 1],
                              onTap: () =>
                                  _navigateToDetail(products[i + 1]),
                              onFavoriteToggle: () {
                                setState(() {
                                  products[i + 1].isFavorite =
                                      !products[i + 1].isFavorite;
                                });
                              },
                            ),
                          )
                        else
                          const Expanded(child: SizedBox()),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDot(bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      width: active ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2E7D32) : Colors.grey[400],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ---------- Category Card ----------

class CategoryCard extends StatelessWidget {
  final String title;
  final String emoji;

  const CategoryCard({super.key, required this.title, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      height: 52,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            radius: 20,
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Product Card ----------

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with love button overlay
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  product.imageUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Icon(Icons.image_not_supported,
                          size: 40, color: Colors.grey),
                    ),
                  ),
                ),
              ),
              // Love button
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onFavoriteToggle,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: product.isFavorite
                          ? Colors.red.shade50
                          : Colors.white.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      product.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color:
                          product.isFavorite ? Colors.red : Colors.grey[600],
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Title
          Text(
            product.title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
          ),

          const SizedBox(height: 2),

          // Rating row
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 16),
              const SizedBox(width: 3),
              Text(
                '${product.rating}',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(width: 2),
              Text(
                '(${product.reviewCount})',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          // Description
          Text(
            product.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
