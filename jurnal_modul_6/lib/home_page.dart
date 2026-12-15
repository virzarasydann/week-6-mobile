import 'package:flutter/material.dart';

import 'tech_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TechModel> _techList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jurnal ListView + FAB")),
      body: _techList.isEmpty
          ? const Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: _techList.length,
              itemBuilder: (context, index) {
                final tech = _techList[index];
                return ListTile(
                  leading: CircleAvatar(backgroundColor: Color(tech.color)),
                  title: Text(tech.name),
                  subtitle: Text(
                    "${tech.platform} - ${tech.lang}\nDate: ${tech.date.day}/${tech.date.month}/${tech.date.year}",
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text("FAB Clicked"),
              action: SnackBarAction(
                label: "Add",
                onPressed: () {
                  _showAddFormDialog(context);
                },
              ),
              duration: const Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _showAddFormDialog(BuildContext context) {
    final nameController = TextEditingController();
    final platformController = TextEditingController();
    final langController = TextEditingController();

    DateTime? selectedDate;
    int? selectedColor;

    final Map<String, int> colorOptions = {
      "Blue": Colors.blue.value,
      "Red": Colors.red.value,
      "Green": Colors.green.value,
    };

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  
                 
                  children: [
                    const Text(
                      "Add New Tech",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(hintText: "Tech Name"),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: platformController,
                      decoration: const InputDecoration(hintText: "Platform"),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: langController,
                      decoration: const InputDecoration(hintText: "Lang"),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedDate == null
                              ? "No date selected"
                              : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        ),
                        OutlinedButton(
                          onPressed: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              setDialogState(() {
                                selectedDate = pickedDate;
                              });
                            }
                          },
                          child: const Text("Select Date"),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<int>(
                      decoration: const InputDecoration(
                        hintText: "Choose Color",
                      ),
                      value: selectedColor,
                      items: colorOptions.entries.map((entry) {
                        return DropdownMenuItem<int>(
                          value: entry.value,
                          child: Text(entry.key),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          selectedColor = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(dialogContext).pop();
                          },
                          child: const Text("Cancel"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isNotEmpty &&
                                platformController.text.isNotEmpty &&
                                langController.text.isNotEmpty &&
                                selectedDate != null &&
                                selectedColor != null) {
                              setState(() {
                                _techList.add(
                                  TechModel(
                                    name: nameController.text,
                                    platform: platformController.text,
                                    lang: langController.text,
                                    date: selectedDate!,
                                    color: selectedColor!,
                                  ),
                                );
                              });
                              Navigator.of(dialogContext).pop();
                            }
                          },
                          child: const Text("Save"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
