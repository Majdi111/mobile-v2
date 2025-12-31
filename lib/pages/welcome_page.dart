import 'package:flutter/material.dart';
import 'dart:math' as math;

class WelcomePage extends StatefulWidget {
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _buttonController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _pageTransitionController;
  late Animation<double> _pageOpacity;

  final List<String> cardImages = [
    'pictures/hair_styling.jpg',
    'pictures/spa.jpg',
    'pictures/nail.jpg',
    'pictures/makeup.jpg',
    'pictures/logo.jpg',
    'pictures/hair_styling.jpg',
    'pictures/spa.jpg',
    'pictures/nail.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    
    _buttonController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 1.03).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );
    
    _pageTransitionController = AnimationController(
      duration: Duration(milliseconds: 1200),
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
        decoration: BoxDecoration(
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
              
              // Main content
              SafeArea(
                child: Column(
                  children: [
                    Spacer(flex: 18),
                    
                    // Main text content
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explore,',
                            style: TextStyle(
                              fontSize: 44,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              height: 1.1,
                              letterSpacing: -0.5,
                            ),
                          ),
                          Text(
                            'discover,',
                            style: TextStyle(
                              fontSize: 44,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              height: 1.1,
                              letterSpacing: -0.5,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'book ',
                                style: TextStyle(
                                  fontSize: 44,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                  height: 1.1,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  colors: [
                                    Color(0xFF8B5CF6),
                                    Color(0xFFD946EF),
                                    Color(0xFFF472B6),
                                  ],
                                ).createShader(bounds),
                                child: Text(
                                  'Glow',
                                  style: TextStyle(
                                    fontSize: 44,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    height: 1.1,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 24),
                          
                          // Description text
                          Text(
                            'Find the best beauty professionals\nnear you. Book appointments with\ntop-rated salons and spas.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withOpacity(0.6),
                              fontWeight: FontWeight.w400,
                              height: 1.6,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    Spacer(flex: 1),
                    
                    // Get Started Button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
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
                              gradient: LinearGradient(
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
                                  margin: EdgeInsets.all(4),
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF1e1e3f),
                                  ),
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                
                                Expanded(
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
                                
                                SizedBox(width: 54), // Balance the arrow on the left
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
          opacity: 0.6, // Make cards appear more in background
          child: Transform.rotate(
            angle: -0.55, // More inclined to the right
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
    final column = index % 3; // 0, 1, 2 for left, center, right
    
    // Gradient shadow: less on left, more on right
    final shadowOpacity = 0.15 + (column * 0.15); // 0.15, 0.30, 0.45
    final blurRadius = 8.0 + (column * 8.0); // 8, 16, 24
    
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
            offset: Offset(column * 3.0, column * 2.0), // Shadow offset increases to the right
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
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF2a2a5a),
                        Color(0xFF3a2a6a),
                      ],
                    ),
                  ),
                  child: Icon(
                    Icons.spa,
                    size: 40,
                    color: Colors.white24,
                  ),
                );
              },
            ),
            // Dark overlay for better visibility of text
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

class CategoryCard {
  final String title;
  final String imagePath;

  CategoryCard({
    required this.title,
    required this.imagePath,
  });
}
