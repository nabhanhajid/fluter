import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';
import '../widgets/destination_card.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Provider.of<FavoriteProvider>(context);
    if (fav.favorites.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          SizedBox(width: 180, child: Image.asset('assets/images/empty_fav.png', fit: BoxFit.contain)),
          const SizedBox(height: 12),
          const Text("You haven’t added any favorites yet."),
        ]),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: fav.favorites.length,
      itemBuilder: (_, i) => DestinationCard(dest: fav.favorites[i], width: double.infinity),
    );
  }
}
