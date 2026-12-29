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

  // CLAYCRAFT BRAND COLOURS
  static const Color terracotta = Color(0xFFB76E50);
  static const Color ivory = Color(0xFFFAF6EF);
  static const Color darkBrown = Color(0xFF49352A);
  static const Color mutedBrown = Color(0xFF928277);
  static const Color borderColor = Color(0xFFE8DED1);
  static const Color mutedClay = Color(0xFFD6A58A);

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
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: const TextStyle(color: darkBrown, fontSize: 14),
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
            fillColor: const Color(0xFFFFFEFC),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: borderColor),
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
    return SizedBox(
      height: 325,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/login.jpg', fit: BoxFit.cover),

          // WARM BROWN OVERLAY
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  darkBrown.withValues(alpha: 0.42),
                  darkBrown.withValues(alpha: 0.70),
                  darkBrown.withValues(alpha: 0.96),
                ],
              ),
            ),
          ),

          // HERO CONTENT
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 38, 22, 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BACK BUTTON
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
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
                ),

                const SizedBox(height: 13),

                // LOGO AND BRAND
                Row(
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      height: 75,
                      width: 75,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CLAYCRAFT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 3,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'ARTISTRY IN EVERY PIECE',
                          style: TextStyle(
                            color: Color(0xFFEAD9CC),
                            fontSize: 9,
                            letterSpacing: 1.8,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 17),

                const Text(
                  'A world shaped\nby your style.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 31,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Discover the beauty of handmade craftsmanship.',
                  style: TextStyle(
                    color: Color(0xFFE9DFD2),
                    fontSize: 11,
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
      padding: const EdgeInsets.fromLTRB(22, 23, 22, 20),
      decoration: BoxDecoration(
        color: ivory,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.9),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: darkBrown.withValues(alpha: 0.10),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // DECORATIVE INDICATOR
          Row(
            children: [
              Container(
                height: 4,
                width: 35,
                decoration: BoxDecoration(
                  color: terracotta,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                height: 4,
                width: 12,
                decoration: BoxDecoration(
                  color: mutedClay,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),

          const SizedBox(height: 19),

          const Text(
            'Welcome back',
            style: TextStyle(
              color: darkBrown,
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.7,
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

          const SizedBox(height: 19),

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

          const SizedBox(height: 12),

          // REMEMBER ME AND FORGOT PASSWORD
          Row(
            children: [
              SizedBox(
                width: 25,
                height: 25,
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

              const SizedBox(width: 6),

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
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: terracotta,
                foregroundColor: Colors.white,
                elevation: 4,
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

          const SizedBox(height: 19),

          // SIGNUP NAVIGATION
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

              Transform.translate(
                offset: const Offset(0, -35),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: buildLoginCard(),
                ),
              ),

              const SizedBox(height: 2),

              const Padding(
                padding: EdgeInsets.only(bottom: 22, left: 12, right: 12),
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
