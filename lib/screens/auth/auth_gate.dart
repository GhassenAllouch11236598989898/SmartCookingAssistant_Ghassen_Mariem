import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import '../../providers/theme_provider.dart';
import 'login_register_screen.dart';
import '../splash/splash_screen.dart';

/// Gate that checks authentication state.
/// If not logged in -> shows LoginRegisterScreen.
/// If logged in -> loads theme from Firebase and shows SplashScreen.
/// On desktop (Windows/Linux/macOS), Firebase is not available,
/// so the gate skips auth and goes directly to the app.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  /// Whether Firebase Auth is available on this platform.
  static bool get _firebaseAuthAvailable {
    if (kIsWeb) return true;
    return Platform.isAndroid || Platform.isIOS;
  }

  @override
  Widget build(BuildContext context) {
    // On desktop platforms, skip auth entirely (Firebase not configured).
    if (!_firebaseAuthAvailable) {
      return const SplashScreen();
    }

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Show loading while checking auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Not logged in -> show login/register
        if (!snapshot.hasData || snapshot.data == null) {
          return const LoginRegisterScreen();
        }

        // Logged in -> load theme from Firebase, then show app
        return _AuthLoaded(user: snapshot.data!);
      },
    );
  }
}

/// Widget that loads Firebase data after login, then shows the app.
class _AuthLoaded extends StatefulWidget {
  final User user;
  const _AuthLoaded({required this.user});

  @override
  State<_AuthLoaded> createState() => _AuthLoadedState();
}

class _AuthLoadedState extends State<_AuthLoaded> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadFirebaseData();
  }

  Future<void> _loadFirebaseData() async {
    try {
      final themeProvider =
          Provider.of<ThemeProvider>(context, listen: false);
      await themeProvider.loadThemeFromFirebase();
    } catch (_) {
      // If Firebase load fails, continue with local preferences
    }
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return const SplashScreen();
  }
}
