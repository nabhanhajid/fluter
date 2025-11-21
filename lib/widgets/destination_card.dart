import 'package:flutter/material.dart';
import '../models/destination_model.dart';
import '../screens/detail_screen.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';

class DestinationCard extends StatelessWidget {
  final Destination dest;
  final double width;
  const DestinationCard({super.key, required this.dest, this.width = 220});

  @override
  Widget build(BuildContext context) {
    final fav = Provider.of<FavoriteProvider>(context);
    final isFav = fav.isFavorite(dest.id);

    return GestureDetector(
      onTap: () {
        Navigator.push(context, PageRouteBuilder(
          pageBuilder: (_, __, ___) => DetailScreen(destination: dest),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
        ));
      },
      child: Container(
        width: width,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0,6))],
          color: Theme.of(context).cardColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: dest.id,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(dest.image, width: width, height: 140, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dest.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        const Icon(Icons.location_on_outlined, size: 14),
                        const SizedBox(width: 4),
                        Text(dest.location, style: const TextStyle(fontSize: 12)),
                      ]),
                      IconButton(
                        onPressed: () => fav.toggleFavorite(dest),
                        icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.redAccent : null),
                      )
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: Colors.amber[700]),
                      const SizedBox(width: 6),
                      Text('${dest.rating}', style: const TextStyle(fontSize: 12)),
                      const Spacer(),
                      Text('IDR ${dest.price.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
