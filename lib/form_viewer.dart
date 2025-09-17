import 'package:flutter/material.dart';

class FormViewerPage extends StatefulWidget {
  final Map<String, dynamic> schema;
  const FormViewerPage({super.key, required this.schema});

  @override
  State<FormViewerPage> createState() => _FormViewerPageState();
}

class _FormViewerPageState extends State<FormViewerPage> {
  final _formKey = GlobalKey<FormState>();
  final List<Map<String, dynamic>> values = [];

  @override
  void initState() {
    super.initState();
    for (var field in widget.schema["fields"]) {
      values.add({
        "name": field["name"],
        "unit": field["unit"],
        "quantity": "",
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.schema["formName"] ?? "Form Viewer")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(widget.schema["description"] ?? "",
                style: const TextStyle(fontSize: 16)),
            Text(widget.schema["notes"] ?? "",
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 20),
            ...values.asMap().entries.map((entry) {
              // final index = entry.key;
              final field = entry.value;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${field["name"]} (${field["unit"]})"),
                      TextFormField(
                        decoration: const InputDecoration(labelText: "Quantity"),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return "Enter quantity";
                          }
                          if (double.tryParse(val) == null) {
                            return "Invalid number";
                          }
                          return null;
                        },
                        onChanged: (val) => field["quantity"] = val,
                      ),
                    ],
                  ),
                ),
              );
            }),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final instance = {
                    "formName": widget.schema["formName"],
                    "description": widget.schema["description"],
                    "notes": widget.schema["notes"],
                    "values": values
                  };
                  debugPrint("Form Instance: $instance");
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Form instance saved!")),
                  );
                }
              },
              child: const Text("Save Instance"),
            ),
          ],
        ),
      ),
    );
  }
}
