import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/dummy_data.dart';
import '../widgets/search_bar.dart';
import '../widgets/destination_card.dart';
import '../models/destination_model.dart';
import '../providers/user_provider.dart';
import '../screens/detail_screen.dart';
import '../screens/search_screen.dart';
import '../screens/favorite_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/about_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  final TextEditingController _searchCtrl = TextEditingController();
  final PageController _pageController = PageController();

  final List<Tab> tabs = const [
    Tab(text: 'Most Viewed'),
    Tab(text: 'Nearby'),
    Tab(text: 'Latest'),
  ];

  @override
  void initState() {
    super.initState();
    // Load user prefs maybe
    Provider.of<UserProvider>(context, listen: false).loadFromPrefs();
  }

  void _onNavTap(int idx) {
    setState(() => _selectedIndex = idx);
  }

  Widget buildHome() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 140,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(left: 16, bottom: 12),
            title: Consumer<UserProvider>(builder: (_, user, __) {
              return Text('Hi, ${user.name ?? 'Traveler'} 👋\nExplore the world', style: const TextStyle(fontSize: 16));
            }),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF0052D4), Color(0xFF4364F7), Color(0xFF6FB1FC)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Column(children: [
            SearchBarWidget(controller: _searchCtrl, onFilterTap: () {
              // filter action
            }),
            const SizedBox(height: 8),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: destinations.length,
                itemBuilder: (_, i) => DestinationCard(dest: destinations[i]),
              ),
            ),
            const SizedBox(height: 12),
            DefaultTabController(
              length: tabs.length,
              child: Column(children: [
                TabBar(tabs: tabs, labelColor: Colors.black, indicatorColor: Colors.blueAccent),
                SizedBox(
                  height: 300,
                  child: TabBarView(children: [
                    gridList(destinations),
                    gridList(destinations.reversed.toList()),
                    gridList(destinations),
                  ]),
                )
              ]),
            )
          ]),
        )
      ],
    );
  }

  Widget gridList(List<Destination> list) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.78, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemBuilder: (_, i) => DestinationCard(dest: list[i], width: double.infinity),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      const FavoriteScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SearchScreen())),
        child: const Icon(Icons.search),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(child: Text('Travelly', style: Theme.of(context).textTheme.headlineSmall)),
            ListTile(title: const Text('About'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()))),
            ListTile(title: const Text('Favorites'), onTap: () => setState(() => _selectedIndex = 1)),
          ],
        ),
      ),
    );
  }
}
