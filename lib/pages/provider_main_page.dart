import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'provider_dashboard.dart';
import 'provider_services_page.dart';
import 'provider_agenda_page.dart';
import 'provider_profile_page.dart';

class ProviderMainPage extends StatefulWidget {
  const ProviderMainPage({super.key});

  @override
  State<ProviderMainPage> createState() => _ProviderMainPageState();
}

class _ProviderMainPageState extends State<ProviderMainPage> {
  int _currentIndex = 0;

  final List<IconData> _icons = [
    Icons.home_rounded,
    Icons.business_rounded,
    Icons.calendar_month_rounded,
    Icons.person_rounded,
  ];

  final List<IconData> _outlinedIcons = [
    Icons.home_outlined,
    Icons.business_outlined,
    Icons.calendar_month_outlined,
    Icons.person_outline_rounded,
  ];

  final List<String> _labels = ['Home', 'Services', 'Agenda', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _currentIndex == 0
          ? ProviderDashboard(
              onTabChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            )
          : _getPage(_currentIndex),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(40, 0, 40, 25),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0D9488),
                    Color(0xFF14B8A6),
                  ],
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0D9488).withOpacity(0.35),
                    blurRadius: 30,
                    spreadRadius: 0,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    final isSelected = _currentIndex == index;
                    return GestureDetector(
                      onTap: () {
                        if (index == _currentIndex) return;
                        HapticFeedback.selectionClick();
                        setState(() => _currentIndex = index);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                        padding: EdgeInsets.symmetric(
                          horizontal: isSelected ? 14 : 8,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  spreadRadius: 0,
                                  offset: const Offset(0, 3),
                                ),
                              ]
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isSelected ? _icons[index] : _outlinedIcons[index],
                            color: isSelected
                                ? const Color(0xFF0D9488)
                                : Colors.white.withOpacity(0.7),
                            size: 24,
                          ),
                          if (isSelected) ...[
                            const SizedBox(width: 8),
                            Text(
                              _labels[index],
                              style: const TextStyle(
                                color: Color(0xFF0D9488),
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                letterSpacing: 0.3,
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
          ),
        ),
      ),
    );
  }

  Widget _getPage(int index) {
    switch (index) {
      case 1:
        return const ProviderServicesPage();
      case 2:
        return const ProviderAgendaPage();
      case 3:
        return const ProviderProfilePage();
      default:
        return const ProviderDashboard();
    }
  }
}
