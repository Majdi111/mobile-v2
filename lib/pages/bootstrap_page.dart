import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../firebase_options.dart';

class BootstrapPage extends StatefulWidget {
  const BootstrapPage({
    super.key,
    required this.onStartNotifications,
  });

  final VoidCallback onStartNotifications;

  @override
  State<BootstrapPage> createState() => _BootstrapPageState();
}

class _BootstrapPageState extends State<BootstrapPage> {
  bool _isLoading = true;
  Object? _error;
  Future<void>? _inFlight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _bootstrap();
    });
  }

  Future<void> _bootstrap() async {
    if (_inFlight != null) {
      return _inFlight;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    _inFlight = () async {
      try {
        await _ensureFirebaseInitialized();

        widget.onStartNotifications();

        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed('/splash');
      } catch (e) {
        if (!mounted) return;
        setState(() {
          _error = e;
          _isLoading = false;
        });
      } finally {
        _inFlight = null;
      }
    }();

    return _inFlight;
  }

  Future<void> _ensureFirebaseInitialized() async {
    // Check if Firebase is already initialized by checking the apps list.
    // This avoids the duplicate-app exception entirely.
    if (Firebase.apps.isNotEmpty) {
      // Already initialized, nothing to do.
      return;
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (e) {
      // If we get a duplicate-app error, it means another code path
      // initialized Firebase between our check and initializeApp call.
      // This is safe to ignore.
      final errorString = e.toString().toLowerCase();
      if (errorString.contains('duplicate-app') ||
          errorString.contains('already exists')) {
        return;
      }
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Seamless splash - matches native splash and app theme
    return Scaffold(
      backgroundColor: const Color(0xFF0a0a1a),
      body: Center(
        child: _error != null
            ? Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Startup failed',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _error?.toString() ?? 'Unknown error',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _isLoading ? null : _bootstrap,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Your logo - matches native splash
                  ClipOval(
                    child: Image.asset(
                      'pictures/logo.jpg',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
