import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;

  static const Color cream = Color(0xFFFAF6EF);
  static const Color brown = Color(0xFF49352A);
  static const Color terracotta = Color(0xFFB76E50);
  static const Color muted = Color(0xFF928277);
  static const Color line = Color(0xFFE8DED1);

  final List<Map<String, dynamic>> pages = [
    {
      'eyebrow': 'DISCOVER THE COLLECTION',
      'title': 'Beauty in Every\nHandmade Detail.',
      'description': 'Every creation has a story. Discover beautifully handcrafted pottery shaped by creativity, passion and skilled artisans. Explore unique pieces where traditional techniques meet timeless beauty, bringing warmth and character to your everyday life.',
      'image': 'assets/images/onboarding_1.jpg',
      'features': [
        {'icon': Icons.handshake_outlined, 'label': 'Handcrafted'},
        {'icon': Icons.auto_awesome_outlined, 'label': 'Unique Designs'},
        {'icon': Icons.favorite_outline, 'label': 'Made with Love'},
      ],
    },
    {
      'eyebrow': 'EXPLORE OUR WORLD',
      'title': 'Find Something\nTruly Special.',
      'description': 'From timeless stoneware to elegant ceramic designs, discover unique pieces that bring warmth and personality to your space. Explore different styles, textures and artistic details, and find something that perfectly reflects your taste and creativity.',
      'image': 'assets/images/onboarding_2.jpeg',
      'features': [
        {'icon': Icons.palette_outlined, 'label': 'Creative Art'},
        {'icon': Icons.spa_outlined, 'label': 'Natural Beauty'},
        {'icon': Icons.home_outlined, 'label': 'Home Decor'},
      ],
    },
    {
      'eyebrow': 'CRAFTED TO LAST',
      'title': 'Bring Art Into\nYour Everyday Life.',
      'description': 'Celebrate traditional craftsmanship and meaningful handmade pieces created to make everyday moments more special. Each creation reflects the dedication of skilled artisans, combining beautiful details, lasting quality and thoughtful design for your home and loved ones.',
      'image': 'assets/images/onboarding_3.jpeg',
      'features': [
        {'icon': Icons.workspace_premium_outlined, 'label': 'Quality Craft'},
        {'icon': Icons.volunteer_activism_outlined, 'label': 'Artisan Care'},
        {'icon': Icons.card_giftcard_outlined, 'label': 'Special Gifts'},
      ],
    },
  ];

  void goNext() {
    if (currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  void skip() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  Widget buildFeature(Map<String, dynamic> feature) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(feature['icon'] as IconData, color: terracotta, size: 23),
          const SizedBox(height: 9),
          Text(
            feature['label'] as String,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 13,
              height: 1.55,
              color: muted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPage(Map<String, dynamic> page, double availableHeight) {
    // Increased image height to use more of the available screen.
    final imageHeight = (availableHeight * 0.50).clamp(250.0, 390.0).toDouble();

    final features = page['features'] as List<Map<String, dynamic>>;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // MAIN POTTERY IMAGE
          SizedBox(
            height: imageHeight,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    page['image'] as String,
                    fit: BoxFit.cover,
                    alignment: [
                      const Alignment(-0.3, 0), // Image 1: slightly right
                      const Alignment(0.3, 0.1), // Image 2: more right
                      const Alignment(0.1, 0), // Image 3: slightly right
                    ][pages.indexOf(page)],
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFEDE3D7),
                        child: const Icon(
                          Icons.image_outlined,
                          size: 50,
                          color: terracotta,
                        ),
                      );
                    },
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.25),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    bottom: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: cream,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        page['eyebrow'] as String,
                        style: const TextStyle(
                          color: brown,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 19),

          // EDITORIAL LABEL
          Row(
            children: [
              Container(height: 2, width: 27, color: terracotta),
              const SizedBox(width: 9),
              Text(
                page['eyebrow'] as String,
                style: const TextStyle(
                  color: terracotta,
                  fontSize: 10,
                  letterSpacing: 1.6,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),

          const SizedBox(height: 11),

          // HEADING
          Text(
            page['title'] as String,
            style: const TextStyle(
              color: brown,
              fontSize: 29,
              height: 1.17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),

          const SizedBox(height: 10),

          // DESCRIPTION
          Text(
            page['description'] as String,
            style: const TextStyle(color: muted, fontSize: 13, height: 1.55),
          ),

          const SizedBox(height: 16),

          // FEATURE PANEL
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 17),
            decoration: BoxDecoration(
              color: const Color(0xFFF2EBE1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: line),
            ),
            child: Row(children: features.map(buildFeature).toList()),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            // BRAND HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 9, 22, 12),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    width: 51,
                    height: 51,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 9),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CLAYCRAFT',
                          style: TextStyle(
                            color: brown,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2.3,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'THE ART OF HANDMADE',
                          style: TextStyle(
                            color: muted,
                            fontSize: 8,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: skip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ONBOARDING PAGES
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return buildPage(pages[index], constraints.maxHeight);
                    },
                  );
                },
              ),
            ),

            // FIXED BOTTOM NAVIGATION
            Container(
              padding: const EdgeInsets.fromLTRB(24, 11, 24, 17),
              decoration: const BoxDecoration(
                color: cream,
                border: Border(top: BorderSide(color: line, width: 0.7)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: List.generate(pages.length, (index) {
                        final active = currentPage == index;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 6),
                          height: 5,
                          width: active ? 27 : 7,
                          decoration: BoxDecoration(
                            color: active
                                ? terracotta
                                : const Color(0xFFDCCFC3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(
                    height: 49,
                    child: ElevatedButton(
                      onPressed: goNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: terracotta,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 19),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            currentPage == 2 ? 'Get Started' : 'Continue',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 9),
                          const Icon(Icons.arrow_forward_rounded, size: 17),
                        ],
                      ),
                    ),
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
