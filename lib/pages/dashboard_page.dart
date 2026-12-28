import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // ClayCraft theme colors
  static const Color terracotta = Color(0xFFB76E50);
  static const Color cream = Color(0xFFFAF6EF);
  static const Color darkBrown = Color(0xFF49352A);
  static const Color softSand = Color(0xFFE8DED1);
  static const Color mutedBrown = Color(0xFF928277);

  int selectedIndex = 0;

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Vases',
      'image':
          'https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=400',
    },
    {
      'name': 'Mugs',
      'image':
          'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?w=400',
    },
    {
      'name': 'Bowls',
      'image':
          'https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?w=400',
    },
    {
      'name': 'Planters',
      'image':
          'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=400',
    },
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Rustic Ceramic Vase',
      'category': 'Handcrafted Vase',
      'price': 'Rs. 1,250',
      'image':
          'https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=600',
    },
    {
      'name': 'Artisan Coffee Mug',
      'category': 'Handcrafted Mug',
      'price': 'Rs. 650',
      'image':
          'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?w=600',
    },
    {
      'name': 'Earth Tone Bowl',
      'category': 'Handcrafted Bowl',
      'price': 'Rs. 850',
      'image':
          'https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?w=600',
    },
    {
      'name': 'Natural Clay Planter',
      'category': 'Handcrafted Planter',
      'price': 'Rs. 950',
      'image':
          'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=600',
    },
  ];

  Widget networkImage(String url, {BoxFit fit = BoxFit.cover}) {
    return Image.network(
      url,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: softSand,
          child: const Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: mutedBrown,
              size: 30,
            ),
          ),
        );
      },
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: softSand,
          child: const Center(
            child: CircularProgressIndicator(color: terracotta, strokeWidth: 2),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: selectedIndex == 0 ? _buildHome() : _buildOtherPage(),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // HOME DASHBOARD
  Widget _buildHome() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 30),
                _buildWelcome(),
                const SizedBox(height: 23),
                _buildSearchBar(),
                const SizedBox(height: 30),
                _buildSectionTitle('Explore Categories', 'View all'),
                const SizedBox(height: 17),
                _buildCategories(),
                const SizedBox(height: 30),
                _buildBanner(),
                const SizedBox(height: 30),
                _buildSectionTitle('Featured Products', 'See all'),
                const SizedBox(height: 17),
                _buildProducts(),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Row(
      children: [
        Image.asset(
          'assets/images/logo.png',
          height: 43,
          width: 43,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.spa_outlined, color: terracotta, size: 38);
          },
        ),
        const SizedBox(width: 9),
        const Text(
          'ClayCraft',
          style: TextStyle(
            color: darkBrown,
            fontSize: 23,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
          ),
        ),
        const Spacer(),
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: softSand),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: darkBrown,
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  // WELCOME
  Widget _buildWelcome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'WELCOME TO CLAYCRAFT',
          style: TextStyle(
            color: terracotta,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 9),
        const Text(
          'Discover something\nbeautiful.',
          style: TextStyle(
            color: darkBrown,
            fontSize: 30,
            height: 1.2,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Handcrafted pieces, made with love and creativity.',
          style: TextStyle(color: mutedBrown, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }

  // SEARCH BAR
  Widget _buildSearchBar() {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: softSand),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: mutedBrown, size: 23),
          const SizedBox(width: 11),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search pottery, ceramics...',
                hintStyle: TextStyle(color: mutedBrown, fontSize: 13),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          const Icon(Icons.tune_rounded, color: terracotta, size: 22),
        ],
      ),
    );
  }

  // SECTION TITLE
  Widget _buildSectionTitle(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: darkBrown,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = 1;
            });
          },
          child: Text(
            action,
            style: const TextStyle(
              color: terracotta,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // CATEGORIES
  Widget _buildCategories() {
    return SizedBox(
      height: 125,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 17),
        itemBuilder: (context, index) {
          final category = categories[index];

          return SizedBox(
            width: 76,
            child: Column(
              children: [
                Container(
                  height: 76,
                  width: 76,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0E5DA),
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: networkImage(category['image']),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  category['name'],
                  style: const TextStyle(
                    color: darkBrown,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // PROMOTIONAL BANNER
  Widget _buildBanner() {
    return Container(
      height: 185,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(23),
        color: const Color(0xFFE9D6C7),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          networkImage(
            'https://images.unsplash.com/photo-1493106641515-6b5631de4bb9?w=1000',
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  darkBrown.withValues(alpha: 0.82),
                  darkBrown.withValues(alpha: 0.50),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'THE BEAUTY OF HANDMADE',
                  style: TextStyle(
                    color: Color(0xFFFFE2CC),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Made by hand,\nLoved forever.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: terracotta,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Text(
                    'Explore Collection',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // FEATURED PRODUCTS
  Widget _buildProducts() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 17,
        childAspectRatio: 0.68,
      ),
      itemBuilder: (context, index) {
        final product = products[index];

        return _buildProductCard(product);
      },
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    bool isFavourite = false;

    return StatefulBuilder(
      builder: (context, setCardState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0E5DA),
                  borderRadius: BorderRadius.circular(19),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    networkImage(product['image']),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () {
                          setCardState(() {
                            isFavourite = !isFavourite;
                          });
                        },
                        child: Container(
                          height: 34,
                          width: 34,
                          decoration: BoxDecoration(
                            color: cream.withValues(alpha: 0.95),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFavourite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFavourite ? terracotta : darkBrown,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product['category'],
              style: const TextStyle(color: mutedBrown, fontSize: 10),
            ),
            const SizedBox(height: 4),
            Text(
              product['name'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: darkBrown,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              product['price'],
              style: const TextStyle(
                color: terracotta,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );
      },
    );
  }

  // OTHER NAVIGATION PAGES (PLACEHOLDERS)
  Widget _buildOtherPage() {
    final titles = ['Home', 'Shop', 'Cart', 'Profile'];

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            [
              Icons.home_outlined,
              Icons.shopping_bag_outlined,
              Icons.shopping_cart_outlined,
              Icons.person_outline_rounded,
            ][selectedIndex],
            color: terracotta,
            size: 55,
          ),
          const SizedBox(height: 14),
          Text(
            titles[selectedIndex],
            style: const TextStyle(
              color: darkBrown,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'This section will be available soon.',
            style: TextStyle(color: mutedBrown, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNavigation() {
    final icons = [
      Icons.home_rounded,
      Icons.shopping_bag_outlined,
      Icons.shopping_cart_outlined,
      Icons.person_outline_rounded,
    ];

    final labels = ['Home', 'Shop', 'Cart', 'Profile'];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: softSand.withValues(alpha: 0.8))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (index) {
              final isSelected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: isSelected ? 15 : 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFF5E8DF)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        icons[index],
                        color: isSelected ? terracotta : mutedBrown,
                        size: 21,
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 6),
                        Text(
                          labels[index],
                          style: const TextStyle(
                            color: terracotta,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
