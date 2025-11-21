import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/favorite_provider.dart';
import 'providers/user_provider.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/home_screen.dart';
import 'screens/about_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;
  final loggedIn = prefs.getBool('loggedIn') ?? false;

  runApp(MyApp(
    initialRoute: seenOnboarding
        ? (loggedIn ? HomeScreen.routeName : SignInScreen.routeName)
        : OnboardingScreen.routeName,
  ));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, this.initialRoute = '/'});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Travel App',
        theme: ThemeData(
          textTheme: GoogleFonts.poppinsTextTheme(),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        initialRoute: initialRoute,
        routes: {
          '/': (_) => const OnboardingScreen(),
          OnboardingScreen.routeName: (_) => const OnboardingScreen(),
          SignInScreen.routeName: (_) => const SignInScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          '/about': (_) => const AboutScreen(),
        },
      ),
    );
  }
}

