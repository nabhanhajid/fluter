import '../models/destination_model.dart';

final List<Destination> destinations = [
  Destination(
    id: 'd1',
    name: 'Mount Azure',
    location: 'Bandung, Indonesia',
    description: 'Pemandangan pegunungan yang menakjubkan, sunrise memukau.',
    price: 250000,
    rating: 4.8,
    image: 'assets/images/mountain1.jpg',
    temperature: 18.0,
    duration: '2D 1N',
  ),
  Destination(
    id: 'd2',
    name: 'Blue Lagoon Beach',
    location: 'Bali, Indonesia',
    description: 'Pantai berpasir putih dan laut biru bening.',
    price: 350000,
    rating: 4.7,
    image: 'assets/images/beach1.jpg',
    temperature: 28.0,
    duration: '3D 2N',
  ),
  Destination(
    id: 'd3',
    name: 'City Lights View',
    location: 'Jakarta, Indonesia',
    description: 'Pusat kota yang modern dengan pemandangan malam menawan.',
    price: 150000,
    rating: 4.5,
    image: 'assets/images/city1.jpg',
    temperature: 30.0,
    duration: '1D',
  ),
  
  // Tambah lagi sesuai kebutuhan...
];
