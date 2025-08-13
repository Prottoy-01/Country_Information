import 'package:flutter/material.dart';
import 'package:travel_guide_app/info_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tourist Guide')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: TextFormField(
                controller: searchController,
                decoration: InputDecoration(
                  labelText: 'Search for a place',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      InformationPage(searchQuery: searchController.text),
                ),
              );
            },
            child: const Text('Search'),
          ),
        ],
      ),
    );
  }
}
