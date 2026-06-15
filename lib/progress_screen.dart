import 'package:flutter/material.dart';
import 'medicine_data.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() =>
      _ProgressScreenState();
}

class _ProgressScreenState
    extends State<ProgressScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Progress"),
        backgroundColor: Colors.green,
      ),
      body: medicines.isEmpty
          ? const Center(
              child: Text(
                "No medicines saved yet",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: medicines.length,
              itemBuilder: (context, index) {
                final med = medicines[index];

                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.only(bottom: 15),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "💊 ${med.name}",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Quantity: ${med.quantity}",
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Days: ${med.days.join(", ")}",
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Today's Schedule",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        
                         Column(
  children: List.generate(
    med.times.length,
    (i) {
      return ListTile(
        leading: Icon(
          med.takenStatus[i]
              ? Icons.check_circle
              : Icons.access_time,
          color: med.takenStatus[i]
              ? Colors.green
              : Colors.orange,
        ),

        title: Text(
          med.times[i],
        ),

        trailing: ElevatedButton(
          onPressed: () {
            setState(() {
              med.takenStatus[i] = true;
            });
          },

          child: Text(
            med.takenStatus[i]
                ? "Taken"
                : "Mark Taken",
          ),
        ),
      );
    },
  ),
),
                        const SizedBox(height: 10),

                        LinearProgressIndicator(
                         value: med.takenStatus.isEmpty
    ? 0
    : med.takenStatus
            .where((e) => e)
            .length /
        med.takenStatus.length,
                          minHeight: 10,
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Progress: ${med.takenStatus.where((e) => e).length}/${med.takenStatus.length}",
                          style: const TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Caregiver: ${med.caregiver}",
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
