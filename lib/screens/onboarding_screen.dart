import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/sign_in_screen.dart';

class OnboardingScreen extends StatefulWidget {
  static const routeName = '/onboarding';
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  final List<Map<String, String>> pages = [
    {'title': 'Explore the world', 'subtitle': 'Find beautiful places and plan your trip.', 'image': 'assets/images/mountain1.jpg'},
    {'title': 'Book your trip', 'subtitle': 'Easy booking with best price guarantee.', 'image': 'assets/images/beach1.jpg'},
    {'title': 'Make memories', 'subtitle': 'Share your travel stories.', 'image': 'assets/images/city1.jpg'},
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, SignInScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  final item = pages[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
                    child: Column(
                      children: [
                        Expanded(
                          child: Hero(
                            tag: 'onboarding_image_$i',
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(item['image']!, fit: BoxFit.cover, width: double.infinity),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(item['title']!, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(item['subtitle']!, textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (i) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 20),
                  height: 6,
                  width: _index == i ? 26 : 10,
                  decoration: BoxDecoration(
                    color: _index == i ? const Color(0xFF4364F7) : Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
              child: Row(
                children: [
                  if (_index < pages.length - 1)
                    TextButton(
                      onPressed: () {
                        _controller.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.ease);
                      },
                      child: const Text('Next'),
                    ),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: _index == pages.length - 1 ? _completeOnboarding : () => _controller.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.ease),
                    child: Text(_index == pages.length - 1 ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
