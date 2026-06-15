import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'emergency_screen.dart';
import 'reminder_screen.dart';
import 'health_tips_screen.dart';
import 'progress_screen.dart';
import 'analytics_screen.dart';
import 'saved_medicines_screen.dart';
import 'medicine_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('medicines');

  runApp(const MediAlertAI());
}
class MediAlertAI extends StatelessWidget {
  const MediAlertAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MediAlert AI',
      home: const HomeScreen(),
    );
  }
}



  class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
    int alertsSent = medicines
        .where((m) =>
            int.parse(m.quantity) <=
            int.parse(m.refillThreshold))
        .length;
  return Scaffold(
    backgroundColor: Colors.blue.shade50,
    appBar: AppBar(
      title: const Text('MediAlert AI'),
      backgroundColor: Colors.red,
    ),
       body: SingleChildScrollView(
  child: Center(
    child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
  elevation: 6,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),
  child: Padding(
    padding: const EdgeInsets.all(20),
    child: Image.asset(
      'assets/logo.png',
      height: 150,
    ),
  ),
),
const SizedBox(height: 20),

Card(
  child: ListTile(
    leading: const Icon(Icons.medication),
    title: const Text("Total Medicines"),
    trailing: Text(
      medicines.length.toString(),
    ),
  ),
),

Card(
  child: ListTile(
    leading: const Icon(
      Icons.warning,
      color: Colors.orange,
    ),
    title: const Text("Refill Alerts"),
    trailing: Text(
      medicines
          .where(
            (m) =>
                int.parse(m.quantity) <=
                int.parse(m.refillThreshold),
          )
          .length
          .toString(),
    ),
  ),
),
            const SizedBox(height: 20),

          

const SizedBox(height: 20),
Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        InkWell(
  onTap: () {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "🔔 Notification Center",
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [

              const Text(
                "⚠ Refill Required",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              ...medicines
                  .where((m) =>
                      int.parse(m.quantity) <=
                      int.parse(
                          m.refillThreshold))
                  .map((m) => Text(
                        "• ${m.name}",
                      )),

              const SizedBox(height: 15),

              const Text(
                "❌ Expired Medicines",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
  "Expiry tracking available in Medicines screen",
),

              const SizedBox(height: 15),

              const Text(
                "⏰ Upcoming Reminders",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              ...medicines
                  .where((m) =>
                      m.times.isNotEmpty)
                  .map((m) => Text(
                        "• ${m.name} - ${m.times.first}",
                      )),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Close"),
          ),
        ],
      ),
    );
  },
  child: Column(
    crossAxisAlignment:
        CrossAxisAlignment.start,
    children: [

      const Text(
        "🔔 Notification Center",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 10),

      Text(
        " Active Alerts",
        style: const TextStyle(
          fontSize: 16,
        ),
      ),
    ],
  ),
),
      ],
    ),
  ),
),

const SizedBox(height: 20),
const Text(
              'Welcome to MediAlert AI',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

           Wrap(
  spacing: 10,
  runSpacing: 10,
  alignment: WrapAlignment.center,
  children: [

    SizedBox(
      width: 180,
      height: 120,
      child: buildMenuCard(
        context,
        "Reminder",
        Icons.alarm,
        const ReminderScreen(),
      ),
    ),

    SizedBox(
      width: 180,
      height: 120,
      child: buildMenuCard(
        context,
        "Medicines",
        Icons.medication,
        const SavedMedicinesScreen(),
      ),
    ),

    SizedBox(
      width: 180,
      height: 120,
      child: buildMenuCard(
        context,
        "Analytics",
        Icons.analytics,
        const AnalyticsScreen(),
      ),
    ),

    SizedBox(
      width: 180,
      height: 120,
      child: buildMenuCard(
        context,
        "Progress",
        Icons.show_chart,
        const ProgressScreen(),
      ),
    ),

    SizedBox(
      width: 180,
      height: 120,
      child: buildMenuCard(
        context,
        "Emergency",
        Icons.emergency,
        const EmergencyScreen(),
      ),
    ),

    SizedBox(
      width: 180,
      height: 120,
      child: buildMenuCard(
        context,
        "Health Tips",
        Icons.favorite,
        const HealthTipsScreen(),
      ),
    ),
  ],
),

          ],
        ),
  ),
  ),
  );
}

                  
                    

  Widget buildMenuCard(
  BuildContext context,
  String title,
  IconData icon,
  Widget screen,
) {
  return Card(
    elevation: 5,
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => screen,
          ),
        );
      },

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 35,
            color: Colors.blue,
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
}
