import 'package:flutter/material.dart';
import 'dart:math' as math;

class WelcomePage extends StatefulWidget {
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _buttonController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _pageTransitionController;
  late Animation<double> _pageOpacity;
  late Animation<Offset> _pageSlide;

  final List<CategoryCard> categories = [
    CategoryCard(
      title: 'Hair Styling',
      imagePath: 'assets/images/hair_styling.jpg',
    ),
    CategoryCard(
      title: 'Spa & Wellness',
      imagePath: 'pictures/spa.jpg',
    ),
    CategoryCard(
      title: 'Nail Care',
      imagePath: 'pictures/nail.jpg',
    ),
    CategoryCard(
      title: 'Makeup',
      imagePath: 'pictures/makeup.jpg',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: Duration(seconds: 20),
      vsync: this,
    )..repeat();
    
    _buttonController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
    
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );
    
    // Page transition animation
    _pageTransitionController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _pageOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pageTransitionController, curve: Curves.easeIn),
    );
    
    _pageSlide = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _pageTransitionController, curve: Curves.easeOut),
    );
    
    _pageTransitionController.forward();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _buttonController.dispose();
    _pageTransitionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a1a3e),
              Color(0xFF16213e),
              Color(0xFF0f3460),
              Color(0xFF533483),
            ],
            stops: [0.0, 0.3, 0.6, 1.0],
          ),
        ),
        child: FadeTransition(
          opacity: _pageOpacity,
          child: SlideTransition(
            position: _pageSlide,
            child: SafeArea(
              child: Column(
            children: [
              // Logo at top
              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset(
                      'pictures/logo.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Title and subtitle
              Column(
                children: [
                  Text(
                    'Welcome to Glow',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your beauty & wellness companion',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                      fontWeight: FontWeight.w300,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),

              // Rotating circular grid of images
              Expanded(
                child: AnimatedBuilder(
                  animation: _rotationController,
                  builder: (context, child) {
                    return Center(
                      child: SizedBox(
                        width: 350,
                        height: 350,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            for (int i = 0; i < categories.length; i++)
                              _buildRotatingImageCard(i),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Get Started Button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ScaleTransition(
                    scale: _buttonScaleAnimation,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF0f3460),
                            Color(0xFF533483),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF533483).withOpacity(0.6),
                            blurRadius: 25,
                            spreadRadius: 4,
                            offset: Offset(0, 12),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/user-type');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Get Started',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 24,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            ],
          ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRotatingImageCard(int index) {
    // Calculate angle for each image (0°, 90°, 180°, 270°)
    final baseAngle = (index / 4) * 2 * math.pi;
    final rotationValue = _rotationController.value * 2 * math.pi;
    final angle = baseAngle + rotationValue;

    // Calculate position in a square formation
    final radius = 140.0; // Distance from center
    final x = radius * math.cos(angle);
    final y = radius * math.sin(angle);

    return Transform.translate(
      offset: Offset(x, y),
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                categories[index].imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[400],
                    child: Icon(
                      Icons.image,
                      size: 60,
                      color: Colors.grey[600],
                    ),
                  );
                },
              ),
            ),

            // Dark overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.5),
                  ],
                ),
              ),
            ),

            // Title at bottom
            Positioned(
              bottom: 15,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  categories[index].title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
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
