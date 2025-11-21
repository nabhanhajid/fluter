import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/destination_model.dart';
import '../widgets/destination_card.dart';

class SearchScreen extends StatefulWidget {
  static const routeName = '/search';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  List<Destination> results = [];

  void _search(String q) {
    final ql = q.toLowerCase();
    setState(() {
      results = destinations.where((d) => d.name.toLowerCase().contains(ql) || d.location.toLowerCase().contains(ql)).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    results = destinations;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _ctrl,
          onChanged: _search,
          decoration: const InputDecoration(hintText: 'Search destinations', border: InputBorder.none),
        ),
      ),
      body: results.isEmpty
          ? Center(child: Text('No destination found'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: results.length,
              itemBuilder: (_, i) => DestinationCard(dest: results[i], width: MediaQuery.of(context).size.width - 24),
            ),
    );
  }
}
