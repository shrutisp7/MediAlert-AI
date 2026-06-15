import 'package:flutter/material.dart';
import 'medicine_data.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SavedMedicinesScreen extends StatefulWidget {
  const SavedMedicinesScreen({super.key});

  @override
  State<SavedMedicinesScreen> createState() =>
      _SavedMedicinesScreenState();
}

class _SavedMedicinesScreenState
    extends State<SavedMedicinesScreen> {
        String searchText = "";

  String getExpiryStatus(String expiryDate) {
    if (expiryDate == "Not Set") {
      return "";
    }

    List<String> parts = expiryDate.split("/");

    DateTime expiry = DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );

    int daysLeft =
        expiry.difference(DateTime.now()).inDays;

    if (daysLeft < 0) {
      return "❌ Expired";
    } else if (daysLeft <= 30) {
      return "⚠ Expiring Soon";
    } else {
      return "✅ Safe";
    }
  }

  @override
  Widget build(BuildContext context) {
    List filteredMedicines = medicines.where((med) {
  return med.name
      .toLowerCase()
      .contains(searchText.toLowerCase());
}).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Medicines"),
        backgroundColor: Colors.blue,
      ),
      
      body: Column(
  children: [

    Padding(
      padding: const EdgeInsets.all(10),
      child: TextField(
        decoration: const InputDecoration(
          hintText: "Search Medicine",
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        onChanged: (value) {
          setState(() {
            searchText = value;
          });
        },
      ),
    ),

    Expanded(
  child: filteredMedicines.isEmpty
      ? const Center(
          child: Text(
            "No medicines found",
            style: TextStyle(fontSize: 18),
          ),
        )
        : ListView.builder(
            itemCount: filteredMedicines.length,  
              itemBuilder: (context, index) {
                final med = filteredMedicines[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "💊 ${med.name}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    
                        const SizedBox(height: 8),

                        Text(
                          "Quantity: ${med.quantity}",
                        ),
                        if (int.parse(med.quantity) <=
    int.parse(med.refillThreshold))
  const Text(
    "⚠ Refill Required Soon",
    style: TextStyle(
      color: Colors.red,
      fontWeight: FontWeight.bold,
    ),
  ),
                    
                        Text(
                          "Days: ${med.days.join(", ")}",
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Reminder Times:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        ...(med.times as List)
                            .map(
                              (time) => Text("⏰ $time"),          
                            ),

                        const SizedBox(height: 8),

                        Text(
                          "Caregiver: ${med.caregiver}"
                        ),

                        Text(
                          "Email: ${med.email}"
                        ),
                        const SizedBox(height: 8),

Text(
  "Expiry Date: ${med.expiryDate}",
),

Text(
  getExpiryStatus(med.expiryDate),
  style: const TextStyle(
    color: Colors.orange,
    fontWeight: FontWeight.bold,
  ),
),

                        const SizedBox(height: 10),

Row(
  children: [

    ElevatedButton.icon(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            TextEditingController nameController =
                TextEditingController(
                    text: med.name);

            TextEditingController quantityController =
                TextEditingController(
                    text: med.quantity);
                    TextEditingController caregiverController =
    TextEditingController(
        text: med.caregiver);

TextEditingController emailController =
    TextEditingController(
        text: med.email);

TextEditingController expiryController =
    TextEditingController(
        text: med.expiryDate);

TextEditingController refillController =
    TextEditingController(
        text: med.refillThreshold);

TextEditingController daysController =
    TextEditingController(
        text: med.days.join(","));

TextEditingController timeController =
    TextEditingController(
        text: med.times.join(","));

            return AlertDialog(
              title: const Text(
                "Edit Medicine",
              ),

              content: SingleChildScrollView(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [

      TextField(
        controller: nameController,
        decoration: const InputDecoration(
          labelText: "Medicine Name",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: quantityController,
        decoration: const InputDecoration(
          labelText: "Quantity",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: daysController,
        decoration: const InputDecoration(
          labelText: "Days",
          hintText: "Mon,Tue,Wed",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: timeController,
        decoration: const InputDecoration(
          labelText: "Reminder Times",
          hintText: "8:00 AM,8:00 PM",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: caregiverController,
        decoration: const InputDecoration(
          labelText: "Caregiver",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: emailController,
        decoration: const InputDecoration(
          labelText: "Email",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: expiryController,
        decoration: const InputDecoration(
          labelText: "Expiry Date",
        ),
      ),

      const SizedBox(height: 10),

      TextField(
        controller: refillController,
        decoration: const InputDecoration(
          labelText: "Refill Threshold",
        ),
      ),
    ],
  ),
),
              actions: [

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {

  med.name = nameController.text;

  med.quantity =
      quantityController.text;

  med.days =
      daysController.text
          .split(",");

  med.times =
      timeController.text
          .split(",");

  med.caregiver =
      caregiverController.text;

  med.email =
      emailController.text;

  med.expiryDate =
      expiryController.text;

  med.refillThreshold =
      refillController.text;
});

                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
      icon: const Icon(Icons.edit),
      label: const Text("Edit"),
    ),

    const SizedBox(width: 10),

    ElevatedButton.icon(
     onPressed: () {
  setState(() {
    medicines.removeAt(index);
  });
},
      icon: const Icon(Icons.delete),
      label: const Text("Delete"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
      ),
    ),
  ],
),
                      ],
                    ),
                  ),
                );
                            },
            ),
          ),
        ],
      ),
    );
  }
}