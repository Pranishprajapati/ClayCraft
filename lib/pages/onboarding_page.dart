import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  // ClayCraft theme colors
  static const Color cream = Color(0xFFF8F5EF);
  static const Color terracotta = Color(0xFFB76E50);
  static const Color darkBrown = Color(0xFF49352A);
  static const Color mutedBrown = Color(0xFF8A796E);
  static const Color lightBrown = Color(0xFFF0E8DE);

  // Three onboarding screens
  final List<Map<String, String>> onboardingData = [
    {
      'number': '01',
      'category': 'THE ART OF HANDMADE',
      'title': 'Discover the Art of Pottery',
      'description': 'Every creation has a story, shaped by skilled hands, creativity, and a deep love for craftsmanship. Explore our collection of beautifully handcrafted pottery and stoneware.',
      'image': 'assets/images/onboarding_1.jpg',
    },
    {
      'number': '02',
      'category': 'MADE FOR YOUR STYLE',
      'title': 'Find Pieces You Love',
      'description': 'From timeless stoneware to beautifully detailed ceramic designs, explore a collection of unique handmade pieces created to suit every taste and style. Whether you are looking for elegant home décor, everyday essentials, or something truly special. ',
      'image': 'assets/images/onboarding_2.jpeg',
    },
    {
      'number': '03',
      'category': 'CRAFTED WITH LOVE',
      'title': 'Bring Art Into Your Home',
      'description': 'Celebrate the beauty of creativity and traditional craftsmanship through our collection of meaningful handmade pottery. Each piece is carefully shaped and thoughtfully designed by skilled artisans, bringing together quality, beauty, and individuality.',
      'image': 'assets/images/onboarding_3.jpeg',
    },
  ];

  // Highlights for each onboarding screen
  final List<List<Map<String, dynamic>>> onboardingFeatures = [
    [
      {'icon': Icons.back_hand_outlined, 'label': 'Handmade'},
      {'icon': Icons.person_outline, 'label': 'Artisan Made'},
      {'icon': Icons.auto_awesome_outlined, 'label': 'One of a Kind'},
    ],
    [
      {'icon': Icons.palette_outlined, 'label': 'Unique Designs'},
      {'icon': Icons.favorite_border, 'label': 'Personal Style'},
      {'icon': Icons.home_outlined, 'label': 'Everyday Beauty'},
    ],
    [
      {'icon': Icons.volunteer_activism_outlined, 'label': 'Made with Care'},
      {'icon': Icons.workspace_premium_outlined, 'label': 'Timeless Craft'},
      {'icon': Icons.card_giftcard_outlined, 'label': 'Meaningful Gifts'},
    ],
  ];

  // Navigate to next page
  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  // Skip onboarding
  void skipOnboarding() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  // Feature item widget
  Widget buildFeatureItem(IconData icon, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: cream,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: terracotta, size: 21),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 10,
              height: 1.3,
              fontWeight: FontWeight.w600,
              color: darkBrown,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        width: 60,
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'CLAYCRAFT',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.5,
                          color: darkBrown,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: skipOnboarding,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: mutedBrown,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ONBOARDING PAGES
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = onboardingData[index];
                  final features = onboardingFeatures[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // LARGE POTTERY IMAGE
                        Expanded(
                          flex: 6,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: Image.asset(
                                  page['image']!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: const Color(0xFFE9DCCB),
                                      child: const Center(
                                        child: Icon(
                                          Icons.image_outlined,
                                          size: 55,
                                          color: terracotta,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // IMAGE CATEGORY LABEL
                              Positioned(
                                left: 16,
                                bottom: 16,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: cream.withValues(alpha: 0.94),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Text(
                                    page['category']!,
                                    style: const TextStyle(
                                      color: darkBrown,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ),
                              ),

                              // PAGE NUMBER
                              Positioned(
                                right: 16,
                                top: 16,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.35),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${page['number']} / 03',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        // TITLE, DESCRIPTION AND FEATURES
                        Expanded(
                          flex: 4,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // TITLE
                                Text(
                                  page['title']!,
                                  style: const TextStyle(
                                    fontSize: 27,
                                    height: 1.2,
                                    fontWeight: FontWeight.w800,
                                    color: darkBrown,
                                    letterSpacing: -0.6,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // DESCRIPTION
                                Text(
                                  page['description']!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 1.6,
                                    color: mutedBrown,
                                  ),
                                ),

                                // CONTROLLED GAP
                                const SizedBox(height: 24),

                                // HIGHLIGHTS SECTION
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 13,
                                  ),
                                  decoration: BoxDecoration(
                                    color: lightBrown,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: terracotta.withValues(alpha: 0.10),
                                    ),
                                  ),
                                  child: Row(
                                    children: features.map((feature) {
                                      return buildFeatureItem(
                                        feature['icon'] as IconData,
                                        feature['label'] as String,
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // BOTTOM NAVIGATION
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 10, 26, 24),
              child: Row(
                children: [
                  // ANIMATED PAGE INDICATORS
                  Expanded(
                    child: Row(
                      children: List.generate(onboardingData.length, (index) {
                        final isActive = currentPage == index;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.only(right: 7),
                          height: 5,
                          width: isActive ? 30 : 8,
                          decoration: BoxDecoration(
                            color: isActive
                                ? terracotta
                                : const Color(0xFFDCCFC3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      }),
                    ),
                  ),

                  // NEXT / GET STARTED BUTTON
                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: terracotta,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            currentPage == onboardingData.length - 1
                                ? 'Get Started'
                                : 'Next',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.arrow_forward_rounded, size: 18),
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
