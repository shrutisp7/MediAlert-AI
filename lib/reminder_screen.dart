import 'package:flutter/material.dart';
import 'medicine.dart';
import 'medicine_data.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  DateTime? selectedDate;
DateTime? expiryDate;
  List<TimeOfDay> reminderTimes = [];

  final TextEditingController medicineController =
      TextEditingController();

  final TextEditingController quantityController =
      TextEditingController();
      final TextEditingController refillController =
    TextEditingController();

  final TextEditingController caregiverNameController =
      TextEditingController();

  final TextEditingController caregiverEmailController =
      TextEditingController();

  final List<String> days = [
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat",
    "Sun"
  ];

  final List<String> selectedDays = [];

  Future<void> pickTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        reminderTimes.add(pickedTime);
      });
    }
  }

  void saveMedicine() {
    final box = Hive.box('medicines');
    if (medicineController.text.isEmpty) return;

    setState(() {

box.add({
  'name': medicineController.text,
  'quantity': quantityController.text,
  'days': List.from(selectedDays),
  'times': reminderTimes
      .map((t) => t.format(context))
      .toList(),
  'caregiver': caregiverNameController.text,
  'email': caregiverEmailController.text,
});
print("Saved Data:");
print(box.values.toList());

      medicines.add(
  Medicine(
    name: medicineController.text,
    quantity: quantityController.text,
    refillThreshold: refillController.text,
    days: List.from(selectedDays),
    times: reminderTimes
        .map((t) => t.format(context))
        .toList(),
        takenStatus:
    List.generate(
      reminderTimes.length,
      (index) => false,
    ),
    expiryDate: expiryDate == null
    ? "Not Set"
    : "${expiryDate!.day}/${expiryDate!.month}/${expiryDate!.year}",
    caregiver: caregiverNameController.text,
    email: caregiverEmailController.text,
  ),
);
      medicineController.clear();
      quantityController.clear();
      refillController.clear();
      caregiverNameController.clear();
      caregiverEmailController.clear();

      selectedDays.clear();
      reminderTimes.clear();
      selectedDate = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Reminder Saved Successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine Reminder"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TextField(
              controller: medicineController,
              decoration: const InputDecoration(
                labelText: "Medicine Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Quantity",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

TextField(
  controller: refillController,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "Refill Threshold",
    border: OutlineInputBorder(),
  ),
),

            const SizedBox(height: 20),

            const Text(
              "Select Days",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: days.map((day) {
                return FilterChip(
                  label: Text(day),
                  selected: selectedDays.contains(day),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedDays.add(day);
                      } else {
                        selectedDays.remove(day);
                      }
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  selectedDate == null
                      ? "Select Start Date"
                      : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                ),
                onPressed: () async {
                  DateTime? pickedDate =
                      await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2050),
                  );

                  if (pickedDate != null) {
                    setState(() {
                      selectedDate = pickedDate;
                    });
                  }
                },
              ),
            ),

const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    icon: const Icon(Icons.calendar_month),
    label: Text(
      expiryDate == null
          ? "Select Expiry Date"
          : "${expiryDate!.day}/${expiryDate!.month}/${expiryDate!.year}",
    ),
    onPressed: () async {
      DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2050),
      );

      if (picked != null) {
        setState(() {
          expiryDate = picked;
        });
      }
    },
  ),
),
            const SizedBox(height: 20),

            const Text(
              "Reminder Times",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ...reminderTimes.map(
              (time) => Card(
                child: ListTile(
                  leading: const Icon(Icons.access_time),
                  title: Text(time.format(context)),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: pickTime,
                icon: const Icon(Icons.add),
                label: const Text("Add Reminder Time"),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: caregiverNameController,
              decoration: const InputDecoration(
                labelText: "Caregiver Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: caregiverEmailController,
              decoration: const InputDecoration(
                labelText: "Caregiver Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveMedicine,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.all(15),
                ),
                child: const Text(
                  "Save Reminder",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Divider(),

            const Text(
              "Saved Medicines",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ...medicines.asMap().entries.map((entry) {
              int index = entry.key;
              var med = entry.value;

              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(
                    Icons.medication,
                    color: Colors.blue,
                    size: 35,
                  ),
                  title: Text(
                    "💊 ${med.name}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "Quantity: ${med.quantity}\n"
"Days: ${med.days.join(", ")}\n"
"Times: ${med.times.join(", ")}\n"
"Caregiver: ${med.caregiver}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        medicines.removeAt(index);
                      });
                    },
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}