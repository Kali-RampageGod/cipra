import 'package:flutter/material.dart';

class SelectAreaPage extends StatefulWidget {
  const SelectAreaPage({super.key});

  @override
  State<SelectAreaPage> createState() => _SelectAreaPageState();
}

class _SelectAreaPageState extends State<SelectAreaPage> {
  final TextEditingController areaController = TextEditingController();

  List<String> areas = [
    "Dadar", "Bandra", "Ghatkopar", "Andheri", "Mulund",
    "Thane", "Kurla", "Vashi", "Borivali", "Chembur",
    "Powai", "Colaba", "Sion", "Kandivali", "Malad"
  ];

  List<String> filteredAreas = [];

  @override
  void initState() {
    super.initState();
    filteredAreas = areas;
  }

  // SHOW LIST IN BOTTOM SHEET
  void openAreaSelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                height: 500,
                child: Column(
                  children: [
                    // Search Bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Search area...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: (query) {
                        setModalState(() {
                          filteredAreas = areas
                              .where((area) => area
                              .toLowerCase()
                              .contains(query.toLowerCase()))
                              .toList();
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // Area List
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredAreas.length,
                        itemBuilder: (context, index) {
                          String area = filteredAreas[index];

                          return ListTile(
                            title: Text(area),
                            onTap: () {
                              setState(() {
                                areaController.text = area;
                              });
                              Navigator.pop(context); // close bottom sheet
                            },
                          );
                        },
                      ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Select Your Area",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // INPUT BOX (READ ONLY)
            TextField(
              controller: areaController,
              readOnly: true,
              onTap: openAreaSelector,
              decoration: InputDecoration(
                labelText: "Tap to select area",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: areaController.text.isEmpty
                    ? null
                    : () {
                  Navigator.pushReplacementNamed(
                    context,
                    "/home",
                    arguments: areaController.text,
                  );
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
