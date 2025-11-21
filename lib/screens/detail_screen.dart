import 'package:flutter/material.dart';
import '../models/destination_model.dart';
import '../widgets/custom_button.dart';

class DetailScreen extends StatelessWidget {
  final Destination destination;
  const DetailScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(destination.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(tag: destination.id, child: Image.asset(destination.image, width: double.infinity, height: 260, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(
                  children: [
                    Expanded(child: Text(destination.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text('IDR ${destination.price.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Row(children: [Icon(Icons.thermostat, size: 16), const SizedBox(width: 4), Text('${destination.temperature}°C')]),
                    ])
                  ],
                ),
                const SizedBox(height: 8),
                Row(children: [Icon(Icons.location_on_outlined), const SizedBox(width: 8), Text(destination.location)]),
                const SizedBox(height: 12),
                Row(children: [Icon(Icons.star), const SizedBox(width: 6), Text('${destination.rating}'), const SizedBox(width: 12), Icon(Icons.schedule), const SizedBox(width: 6), Text(destination.duration)]),
                const SizedBox(height: 16),
                Text('About', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(destination.description),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Book Now',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking Successful!')));
                  },
                )
              ]),
            )
          ],
        ),
      ),
    );
  }
}
