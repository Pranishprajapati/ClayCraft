import 'package:material_ui/material_ui.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  // CLAYCRAFT BRAND COLOURS
  static const Color terracotta = Color(0xFFB76E50);
  static const Color ivory = Color(0xFFFAF6EF);
  static const Color darkBrown = Color(0xFF49352A);
  static const Color mutedBrown = Color(0xFF928277);
  static const Color borderColor = Color(0xFFE8DED1);
  static const Color mutedClay = Color(0xFFD6A58A);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),

        const SizedBox(height: 7),

        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: const TextStyle(color: darkBrown, fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFB7AAA0), fontSize: 12),
            prefixIcon: Icon(icon, color: terracotta, size: 19),
            suffixIcon: isPassword
                ? IconButton(
                    onPressed: onToggle,
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: mutedBrown,
                      size: 19,
                    ),
                  )
                : null,
            filled: true,
            fillColor: const Color(0xFFFFFEFC),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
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
      height: 320,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // BACKGROUND IMAGE
          Image.asset('assets/images/signup.jpg', fit: BoxFit.cover),

          // WARM BROWN OVERLAY
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  darkBrown.withValues(alpha: 0.42),
                  darkBrown.withValues(alpha: 0.72),
                  darkBrown.withValues(alpha: 0.96),
                ],
              ),
            ),
          ),

          // HERO CONTENT
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 38, 22, 20),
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

                const SizedBox(height: 12),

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

                const SizedBox(height: 15),

                // HEADING
                const Text(
                  'Join the art\nof handmade.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.7,
                  ),
                ),

                const SizedBox(height: 7),

                // DESCRIPTION
                const Text(
                  'Create your account and discover something beautiful.',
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

  // SIGNUP FORM CARD
  Widget buildSignupCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(21, 23, 21, 20),
      decoration: BoxDecoration(
        color: ivory,
        borderRadius: BorderRadius.circular(27),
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
          // DECORATIVE ACCENT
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

          const SizedBox(height: 18),

          const Text(
            'Create your account',
            style: TextStyle(
              color: darkBrown,
              fontSize: 25,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'A little creativity, a little craftsmanship, '
            'and a world of beautiful pottery.',
            style: TextStyle(color: mutedBrown, fontSize: 11, height: 1.5),
          ),

          const SizedBox(height: 21),

          // FULL NAME
          buildInputField(
            label: 'Full Name',
            hint: 'Enter your full name',
            icon: Icons.person_outline_rounded,
            controller: nameController,
          ),

          const SizedBox(height: 15),

          // EMAIL
          buildInputField(
            label: 'Email Address',
            hint: 'Enter your email address',
            icon: Icons.mail_outline_rounded,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 15),

          // PHONE
          buildInputField(
            label: 'Phone Number',
            hint: 'Enter your phone number',
            icon: Icons.phone_outlined,
            controller: phoneController,
            keyboardType: TextInputType.phone,
          ),

          const SizedBox(height: 15),

          // PASSWORD
          buildInputField(
            label: 'Password',
            hint: 'Create a strong password',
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

          const SizedBox(height: 15),

          // CONFIRM PASSWORD
          buildInputField(
            label: 'Confirm Password',
            hint: 'Enter your password again',
            icon: Icons.verified_user_outlined,
            controller: confirmPasswordController,
            isPassword: true,
            obscureText: obscureConfirmPassword,
            onToggle: () {
              setState(() {
                obscureConfirmPassword = !obscureConfirmPassword;
              });
            },
          ),

          const SizedBox(height: 23),

          // CREATE ACCOUNT BUTTON
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: createAccount,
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
                    'Create Account',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),

                  SizedBox(width: 12),

                  Icon(Icons.arrow_forward_rounded, size: 19),
                ],
              ),
            ),
          ),

          const SizedBox(height: 17),

          // LOGIN LINK
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Flexible(
                child: Text(
                  'Already have an account?',
                  style: TextStyle(color: mutedBrown, fontSize: 11),
                ),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: const Text(
                  'Login',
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

  // TEMPORARY CREATE ACCOUNT NAVIGATION
  void createAccount() {
    Navigator.pushReplacementNamed(context, '/login');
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
                  padding: const EdgeInsets.symmetric(horizontal: 19),
                  child: buildSignupCard(),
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
