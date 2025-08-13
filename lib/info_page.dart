import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:travel_guide_app/homepage.dart';

class InformationPage extends StatefulWidget {
  final String searchQuery;

  const InformationPage({super.key, required this.searchQuery});

  @override
  State<InformationPage> createState() => _InformationPageState();
}

class _InformationPageState extends State<InformationPage> {
  Map<String, dynamic> data = {};

  @override
  void initState() {
    super.initState();
    apiCallFunction();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Information for ${widget.searchQuery}')),
      body: data.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.separated(
                itemCount: 1,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Country: ${data['name']['common']}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Capital: ${data['capital']?.join(', ') ?? 'N/A'}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Text('Full Name: ${data['name']['official']}'),
                      const SizedBox(height: 10),
                      Text('Region: ${data['region']}'),
                      const SizedBox(height: 10),
                      Text('Subregion: ${data['subregion']}'),
                      const SizedBox(height: 10),
                      Text('Population: ${data['population']}'),
                      const SizedBox(height: 10),
                      Text('Area: ${data['area']} km²'),
                      const SizedBox(height: 10),
                      Text(
                        'Languages: ${data['languages']?.values.join(', ') ?? 'N/A'}',
                      ),

                      const SizedBox(height: 10),
                      Text(
                        'Currencies: ${data['currencies']?.values.map((c) => c['name']).join(', ') ?? 'N/A'}',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Timezones: ${data['timezones']?.join(', ') ?? 'N/A'}',
                      ),

                      const SizedBox(height: 10),
                      Image.network(
                        data['flags']['png'] ?? '',
                        height: 100,
                        width: 100,
                        errorBuilder: (context, error, stackTrace) {
                          return const Text('Flag image not available');
                        },
                      ),

                      const SizedBox(height: 10),
                      Text(
                        'Continents: ${data['continents']?.join(', ') ?? 'N/A'}',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Demonym: ${data['demonyms']?['eng']?['f'] ?? 'N/A'}',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Independence: ${data['independent'] ? 'Yes' : 'No'}',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Gini Index: ${data['gini']?.values.join(', ') ?? 'N/A'}',
                      ),
                      const SizedBox(height: 10),
                      Text('Calling Codes: ${data['idd']?['root'] ?? 'N/A'}'),

                      const SizedBox(height: 10),

                      Text(
                        'Population Density: ${data['population'] != null && data['area'] != null ? (data['population'] / data['area']).toStringAsFixed(2) : 'N/A'} people/km²',
                      ),

                      const SizedBox(height: 10),

                      Text('Borders: ${data['borders']?.join(', ') ?? 'N/A'}'),

                      const SizedBox(height: 10),
                      Text('Landlocked: ${data['landlocked'] ? 'Yes' : 'No'}'),
                      const SizedBox(height: 10),
                      Text('Status: ${data['status'] ?? 'N/A'}'),

                      const SizedBox(height: 10),
                      Text('Un Member: ${data['unMember'] ? 'Yes' : 'No'}'),
                      const SizedBox(height: 10),
                      Text('Fifa Code: ${data['fifa'] ?? 'N/A'}'),
                    ],
                  );
                },
                separatorBuilder: (context, index) => const Divider(),
              ),
            ),
    );
  }

  Future<void> apiCallFunction() async {
    final url = 'https://restcountries.com/v3.1/name/${widget.searchQuery}';
    var uri = Uri.parse(url);

    var response = await http.get(uri);
    if (response.statusCode != 200) {
      blankScreen();
      return;
    } else {
      var datainfo = response.body;
      var json = jsonDecode(datainfo);
      setState(() {
        data = json[0];
      });
    }
  }

  void blankScreen() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('No Data Found'),
          content: const Text('Please try searching for a different place.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                ); //i CAN NOT USE THE BELOW NAVIGATOR.POP() METHOD WITHOUT THIS NAVIGATOR.POP() METHOD
                // because it will not navigate to HomePage DIRECTLY CLOSING THE DIALOG BOX, it will just close the dialog.fOE MORE INFO SEE BELOW..
                Navigator.pop(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}




/*The problem is that Navigator.pop() is not used to navigate to a new page — it only closes the current screen or dialog.
In your code, you’re trying to pass a MaterialPageRoute to Navigator.pop(), but that’s not how Flutter navigation works.

Why it’s not going back to HomePage
Navigator.pop(context) → closes the dialog and optionally returns a value to the previous screen.

Navigator.push(context, route) → opens a new screen.

Navigator.pushReplacement(context, route) → replaces the current screen with another.

In your case, when the "OK" button is pressed:

First, you must close the AlertDialog.

Then, navigate back to HomePage.*/