import 'package:flutter/material.dart';
import 'form_builder.dart';
import 'form_viewer.dart';

void main() {
  runApp(const PartyFoodApp());
}

class PartyFoodApp extends StatelessWidget {
  const PartyFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Party Food',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Party Food")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const FormBuilderPage()));
              },
              child: const Text("Build Form"),
            ),
            ElevatedButton(
              onPressed: () {
                // Example schema to load viewer
                final schema = {
                  "formName": "Birthday Party Food",
                  "description": "Ingredients for 50 people",
                  "notes": "Buy fresh vegetables",
                  "fields": [
                    {"name": "Rice", "unit": "kg"},
                    {"name": "Chicken", "unit": "kg"},
                    {"name": "Oil", "unit": "liters"},
                  ]
                };
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => FormViewerPage(schema: schema)),
                );
              },
              child: const Text("View Form"),
            ),
          ],
        ),
      ),
    );
  }
}
