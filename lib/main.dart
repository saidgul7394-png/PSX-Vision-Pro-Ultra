import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'presentation/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Try-catch block for Firebase initialization, falling back to mock state
  // if services are unavailable or not configured. This prevents application crashes.
  try {
    // await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Firebase init deferred: Running in offline mock mode ($e)");
  }
  
  runApp(
    const ProviderScope(
      child: PSXVisionProApp(),
    ),
  );
}

class PSXVisionProApp extends ConsumerWidget {
  const PSXVisionProApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Premium theme selection based on our app's visual guidelines
    final isDark = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'PSX Vision Pro Ultra',
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      
      // Light Mode Theme config
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC), // soft cool off-white
        primaryColor: const Color(0xFF0F172A), // deep charcoal slate
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F172A),
          brightness: Brightness.light,
          primary: const Color(0xFF0F172A),
          secondary: const Color(0xFF10B981), // Bullish vibrant green
          error: const Color(0xFFEF4444), // Bearish vibrant red
          surface: Colors.white,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme).copyWith(
          displayLarge: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: const Color(0xFF0F172A)),
          displayMedium: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: const Color(0xFF0F172A)),
          titleLarge: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, color: const Color(0xFF0F172A)),
          bodyLarge: GoogleFonts.inter(color: const Color(0xFF334155)),
        ),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
      ),

      // Dark Mode Theme config (Bloomberg/TradingView style Terminal dark)
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF020617), // Deep space blue/black slate
        primaryColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF8FAFC),
          secondary: Color(0xFF10B981), // Bullish Green
          error: Color(0xFFEF4444), // Bearish Red
          surface: Color(0xFF0B132B), // Glassmorphism card back
          background: Color(0xFF020617),
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
          displayLarge: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: const Color(0xFFF8FAFC)),
          displayMedium: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: const Color(0xFFF8FAFC)),
          titleLarge: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, color: const Color(0xFFF8FAFC)),
          bodyLarge: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
        ),
        cardTheme: CardTheme(
          color: const Color(0xFF0B132B),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF1E293B)),
          ),
        ),
      ),
      
      home: const SplashScreen(),
    );
  }
}

// Global Theme provider simple state
final themeModeProvider = StateProvider<bool>((ref) => true); // starts in dark mode
