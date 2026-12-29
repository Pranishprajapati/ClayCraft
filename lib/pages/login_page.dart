import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool obscurePassword = true;
  bool rememberMe = false;

  static const Color terracotta = Color(0xFFB76E50);
  static const Color ivory = Color(0xFFFAF6EF);
  static const Color darkBrown = Color(0xFF49352A);
  static const Color mutedBrown = Color(0xFF928277);
  static const Color borderColor = Color(0xFFE8DED1);
  static const Color white = Color(0xFFFFFEFC);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // INPUT FIELD
  Widget buildInputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: darkBrown,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: const TextStyle(
            color: darkBrown,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFB7AAA0), fontSize: 13),
            prefixIcon: Icon(icon, color: terracotta, size: 20),
            suffixIcon: isPassword
                ? IconButton(
                    onPressed: onToggle,
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: mutedBrown,
                      size: 20,
                    ),
                  )
                : null,
            filled: true,
            fillColor: white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 19,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: borderColor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: terracotta, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // HERO SECTION
  Widget buildHero() {
    final screenHeight = MediaQuery.of(context).size.height;
    final heroHeight = (screenHeight * 0.40).clamp(290.0, 350.0).toDouble();

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/login.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),

          // WARM IMAGE OVERLAY
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  darkBrown.withValues(alpha: 0.35),
                  darkBrown.withValues(alpha: 0.62),
                  darkBrown.withValues(alpha: 0.91),
                ],
              ),
            ),
          ),

          // BACK BUTTON AND BRAND
          Positioned(
            top: 35,
            left: 24,
            right: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                ),

                const SizedBox(height: 9),

                Row(
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      height: 72,
                      width: 72,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 11),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CLAYCRAFT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2.8,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'ARTISTRY IN EVERY PIECE',
                          style: TextStyle(
                            color: Color(0xFFEAD9CC),
                            fontSize: 9,
                            letterSpacing: 1.7,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // HERO HEADING AND SUBTITLE
          const Positioned(
            left: 24,
            right: 24,
            bottom: 65,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'A world shaped\nby your style.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    height: 1.13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
                SizedBox(height: 9),
                Text(
                  'Discover the beauty of handmade craftsmanship.',
                  style: TextStyle(
                    color: Color(0xFFE9DFD2),
                    fontSize: 12,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // LOGIN FORM CARD
  Widget buildLoginCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(23, 25, 23, 21),
      decoration: BoxDecoration(
        color: ivory,
        borderRadius: BorderRadius.circular(27),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.95),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: darkBrown.withValues(alpha: 0.09),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // DECORATIVE DETAIL
          Row(
            children: [
              Container(
                height: 4,
                width: 37,
                decoration: BoxDecoration(
                  color: terracotta,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 7),
              Container(
                height: 4,
                width: 13,
                decoration: BoxDecoration(
                  color: const Color(0xFFD6A58A),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            'Welcome back',
            style: TextStyle(
              color: darkBrown,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Your next favourite piece is waiting for you.',
            style: TextStyle(color: mutedBrown, fontSize: 12, height: 1.5),
          ),

          const SizedBox(height: 25),

          // EMAIL
          buildInputField(
            label: 'Email Address',
            hint: 'Enter your email address',
            icon: Icons.mail_outline_rounded,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 20),

          // PASSWORD
          buildInputField(
            label: 'Password',
            hint: 'Enter your password',
            icon: Icons.lock_outline_rounded,
            controller: passwordController,
            isPassword: true,
            obscureText: obscurePassword,
            onToggle: () {
              setState(() {
                obscurePassword = !obscurePassword;
              });
            },
          ),

          const SizedBox(height: 13),

          // REMEMBER ME AND FORGOT PASSWORD
          Row(
            children: [
              SizedBox(
                width: 23,
                height: 23,
                child: Checkbox(
                  value: rememberMe,
                  activeColor: terracotta,
                  side: const BorderSide(color: borderColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value ?? false;
                    });
                  },
                ),
              ),
              const SizedBox(width: 7),
              const Text(
                'Remember me',
                style: TextStyle(color: mutedBrown, fontSize: 11),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  // Forgot password functionality can be added later.
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: terracotta,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 21),

          // LOGIN BUTTON
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: terracotta,
                foregroundColor: Colors.white,
                elevation: 3,
                shadowColor: terracotta.withValues(alpha: 0.25),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Log In',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward_rounded, size: 19),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // CREATE ACCOUNT
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Flexible(
                child: Text(
                  "Don't have an account?",
                  style: TextStyle(color: mutedBrown, fontSize: 12),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signup');
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.only(left: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Create Account',
                  style: TextStyle(
                    color: terracotta,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // MAIN SCREEN
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              buildHero(),

              // LOGIN CARD OVERLAP
              Transform.translate(
                offset: const Offset(0, -28),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: buildLoginCard(),
                ),
              ),

              const SizedBox(height: 1),

              // FOOTER
              const Padding(
                padding: EdgeInsets.only(bottom: 24, left: 12, right: 12),
                child: Text(
                  'HANDCRAFTED WITH LOVE  •  MADE TO BE YOURS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFAA9A8C),
                    fontSize: 8,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
