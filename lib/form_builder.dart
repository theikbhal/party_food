import 'package:flutter/material.dart';

class FormBuilderPage extends StatefulWidget {
  const FormBuilderPage({super.key});

  @override
  State<FormBuilderPage> createState() => _FormBuilderPageState();
}

class _FormBuilderPageState extends State<FormBuilderPage> {
  final _formKey = GlobalKey<FormState>();
  String formName = "";
  String formDescription = "";
  String formNotes = "";
  final List<Map<String, dynamic>> fields = [];

  void addField() {
    setState(() {
      fields.add({"name": "", "unit": "kg"});
    });
  }

  void removeField(int index) {
    setState(() {
      fields.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Builder")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: "Form Name"),
              onChanged: (val) => formName = val,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (val) => formDescription = val,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: "Notes"),
              onChanged: (val) => formNotes = val,
            ),
            const SizedBox(height: 20),
            ...fields.asMap().entries.map((entry) {
              final index = entry.key;
              final field = entry.value;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      TextFormField(
                        decoration:
                            const InputDecoration(labelText: "Field Name"),
                        onChanged: (val) => field["name"] = val,
                      ),
                      DropdownButtonFormField<String>(
                        value: field["unit"],
                        items: const [
                          "kg",
                          "grams",
                          "liters",
                          "milliliters",
                          "units",
                          "custom"
                        ]
                            .map((u) =>
                                DropdownMenuItem(value: u, child: Text(u)))
                            .toList(),
                        onChanged: (val) => setState(() => field["unit"] = val),
                        decoration: const InputDecoration(labelText: "Unit"),
                      ),
                      if (field["unit"] == "custom")
                        TextFormField(
                          decoration:
                              const InputDecoration(labelText: "Custom Unit"),
                          onChanged: (val) => field["customUnit"] = val,
                        ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => removeField(index),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }),
            ElevatedButton.icon(
              onPressed: addField,
              icon: const Icon(Icons.add),
              label: const Text("Add Field"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final schema = {
                  "formName": formName,
                  "description": formDescription,
                  "notes": formNotes,
                  "fields": fields
                };
                debugPrint("Form Schema: $schema");
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Form schema saved (console)")),
                );
              },
              child: const Text("Save Form Schema"),
            ),
          ],
        ),
      ),
    );
  }
}
