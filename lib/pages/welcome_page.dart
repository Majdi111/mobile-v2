import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _buttonController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _pageTransitionController;
  late Animation<double> _pageOpacity;

  // Images from the pictures folder (wlc1-wlc8)
  final List<String> cardImages = [
    'pictures/wlc1.jpg',
    'pictures/wlc2.jpg',
    'pictures/wlc3.jpg',
    'pictures/wlc4.jpg',
    'pictures/wlc5.jpg',
    'pictures/wlc6.jpg',
    'pictures/wlc7.jpg',
    'pictures/wlc8.jpg',
  ];

  @override
  void initState() {
    super.initState();

    // Float controller for gentle floating animation
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 1.03).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );

    _pageTransitionController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _pageOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pageTransitionController, curve: Curves.easeIn),
    );

    _pageTransitionController.forward();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _buttonController.dispose();
    _pageTransitionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0a0a1a),
              Color(0xFF12122a),
              Color(0xFF1a1a3e),
              Color(0xFF251a4a),
            ],
            stops: [0.0, 0.3, 0.6, 1.0],
          ),
        ),
        child: FadeTransition(
          opacity: _pageOpacity,
          child: Stack(
            children: [
              // Diagonal floating cards background
              _buildDiagonalCards(screenSize),

              // Dark gradient overlay for better text readability
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.1),
                      Colors.black.withOpacity(0.5),
                      Colors.black.withOpacity(0.85),
                    ],
                    stops: const [0.0, 0.3, 0.6, 1.0],
                  ),
                ),
              ),

              // Centered Logo
              Positioned(
                top: screenSize.height * 0.12,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.5),
                          blurRadius: 40,
                          spreadRadius: 8,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'pictures/logo.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  Colors.purple[700]!,
                                  Colors.pink[400]!,
                                ],
                              ),
                            ),
                            child: const Icon(
                              Icons.spa,
                              size: 60,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),

              // Main content
              SafeArea(
                left: false,
                right: false,
                child: Column(
                  children: [
                    const Spacer(flex: 12),

                    // Main text content
                    Padding(
                      padding: const EdgeInsets.only(left: 0, right: 150),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Colors.white,
                                Color(0xFFE0E0E0),
                              ],
                            ).createShader(bounds),
                            child: const Text(
                              'Explore',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.15,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFFB794F4),
                                Color(0xFFE879F9),
                              ],
                            ).createShader(bounds),
                            child: const Text(
                              'Discover',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.15,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFFF472B6),
                                Color(0xFFFB7185),
                              ],
                            ).createShader(bounds),
                            child: const Text(
                              'Book',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.15,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Description text
                          Text(
                            'Find the best beauty\nprofessionals near you.\nBook appointments with\ntop-rated salons and spas.',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.7),
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(flex: 1),

                    // Get Started Button
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 40),
                      child: ScaleTransition(
                        scale: _buttonScaleAnimation,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/user-type');
                          },
                          child: Container(
                            width: double.infinity,
                            height: 52,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF6366F1),
                                  Color(0xFF8B5CF6),
                                ],
                              ),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                // Arrow circle
                                Container(
                                  margin: const EdgeInsets.all(4),
                                  width: 44,
                                  height: 44,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF1e1e3f),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                const Expanded(
                                  child: Center(
                                    child: Text(
                                      'Get started',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                    width: 54), // Balance the arrow on the left
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDiagonalCards(Size screenSize) {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        final floatOffset = _floatController.value * 8;

        return Opacity(
          opacity: 0.6,
          child: Transform.rotate(
            angle: -0.55,
            child: Transform.translate(
              offset: Offset(160, -280 + floatOffset),
              child: SizedBox(
                width: screenSize.width * 2,
                height: screenSize.height * 1.8,
                child: Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: List.generate(24, (index) {
                    return _buildFloatingCard(index, screenSize);
                  }),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFloatingCard(int index, Size screenSize) {
    final imageIndex = index % cardImages.length;
    final column = index % 3;

    final shadowOpacity = 0.15 + (column * 0.15);
    final blurRadius = 8.0 + (column * 8.0);

    return Container(
      width: (screenSize.width - 80) / 3,
      height: ((screenSize.width - 80) / 3) * 1.4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(shadowOpacity),
            blurRadius: blurRadius,
            spreadRadius: 1,
            offset: Offset(column * 3.0, column * 2.0),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              cardImages[imageIndex],
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF2a2a5a),
                        Color(0xFF3a2a6a),
                      ],
                    ),
                  ),
                  child: const Icon(
                    Icons.spa,
                    size: 40,
                    color: Colors.white24,
                  ),
                );
              },
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.4),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
