import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'medicine_data.dart';

import 'medicine.dart';
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int totalMedicines = medicines.length;

int totalDoses = 0;
int takenDoses = 0;



for (var med in medicines) {
  totalDoses += med.times.length;

  takenDoses +=
      med.takenStatus.where((e) => e).length;
}
int pendingDoses = totalDoses - takenDoses;
int currentStreak = takenDoses;
double adherence =
    totalDoses == 0
        ? 0
        : (takenDoses / totalDoses) * 100;

        int healthScore = 100;

        int alertsSent = 0;
for (var med in medicines) {

  if (int.parse(med.quantity) <=
      int.parse(med.refillThreshold)) {
    alertsSent++;
  }

  if (getExpiryStatus(med.expiryDate) ==
      "⚠ Expiring Soon") {
    alertsSent++;
  }

  if (getExpiryStatus(med.expiryDate) ==
      "❌ Expired") {
    alertsSent++;
  }
}

for (var med in medicines) {
  if (int.parse(med.quantity) <=
      int.parse(med.refillThreshold)) {
    healthScore -= 10;
  }

  if (getExpiryStatus(med.expiryDate) ==
      "⚠ Expiring Soon") {
    healthScore -= 10;
  }

  if (getExpiryStatus(med.expiryDate) ==
      "❌ Expired") {
    healthScore -= 20;
  }
}

if (healthScore < 0) {
  healthScore = 0;
}  
int caregiverCount =
    medicines
        .map((m) => m.caregiver)
        .toSet()
        .length;


    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Analytics Dashboard"),
        backgroundColor: Colors.deepPurple,
      ),
           body: SingleChildScrollView(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
    children: [

      Card(
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [

              ListTile(
                leading: const Icon(Icons.medication),
                title: const Text(
                  "Total Medicines",
                ),
                trailing: Text(
                  "$totalMedicines",
                ),
              ),
          

              ListTile(
                leading: const Icon(
                  Icons.check_circle,
                ),
                title: const Text(
                  "Taken Doses",
                ),
                trailing: Text(
                  "$takenDoses",
                ),
              ),

              ListTile(
                leading: const Icon(
                  Icons.schedule,
                ),
                title: const Text(
                  "Total Doses",
                ),
                trailing: Text(
                  "$totalDoses",
                ),
              ),

              ListTile(
                leading: const Icon(
                  Icons.analytics,
                ),
                title: const Text(
                  "Adherence",
                ),
                trailing: Text(
                  "${adherence.toStringAsFixed(1)}%",
                ),
              ),
            ],
          ),        
        ),
      ),
      const SizedBox(height: 15),


            // Health Score
            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 50,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Health Score",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "$healthScore / 100",
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),
            Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Dashboard Summary",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 15),

        ListTile(
          leading: Icon(Icons.medication),
          title: Text("Total Medicines"),
          trailing: Text("$totalMedicines"),
        ),

        ListTile(
          leading: Icon(Icons.favorite,
              color: Colors.red),
          title: Text("Health Score"),
          trailing: Text("$healthScore"),
        ),

        ListTile(
          leading: Icon(Icons.local_fire_department,
              color: Colors.orange),
          title: Text("Current Streak"),
          trailing: Text("$currentStreak Days"),
        ),

        ListTile(
          leading: Icon(Icons.trending_up,
              color: Colors.green),
          title: Text("Adherence"),
          trailing: Text(
  "${adherence.toStringAsFixed(1)}%",
),
        ),
      ],
    ),
  ),
),

            // Streak
            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      color: Colors.orange,
                      size: 50,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Current Streak",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
  "$currentStreak Days",
  style: const TextStyle(
    fontSize: 28,
    color: Colors.deepOrange,
    fontWeight: FontWeight.bold,
  ),
),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),
            Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Medication Calendar",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        TableCalendar(
          firstDay: DateTime.utc(2024, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: DateTime.now(),
        ),
      ],
    ),
  ),
),

Card(
  child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: const [

        Text(
          "Calendar Legend",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 10),

        Text("🟢 Medicine Taken"),

        SizedBox(height: 5),

        Text("🔴 Missed Dose"),

        SizedBox(height: 5),

        Text("🟡 Pending"),
      ],
    ),
  ),
),  


Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:  [
        Text(
          "Statistics",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 15),

        ListTile(
          leading: Icon(Icons.medication),
          title: Text("Total Medicines"),
          trailing: Text("$totalMedicines"),
        ),

        ListTile(
          leading: Icon(Icons.check_circle,
              color: Colors.green),
          title: Text("Taken Today"),
          trailing: Text("$takenDoses"),
        ),

        ListTile(
          leading: Icon(Icons.access_time,
              color: Colors.orange),
          title: Text("Pending"),
          trailing: Text("$pendingDoses"),
        ),

        ListTile(
          leading: Icon(Icons.trending_up,
              color: Colors.blue),
          title: Text("Adherence"),
          trailing: Text(
  "${adherence.toStringAsFixed(1)}%",
),
        ),
      ],
    ),
  ),
),
            // Upcoming Actions
Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          "Upcoming Actions",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

if (medicines.isEmpty)
  const ListTile(
    leading: Icon(
      Icons.check_circle,
      color: Colors.green,
    ),
    title: Text("No pending actions"),
  ),
        ...medicines.map((med) {

          if (int.parse(med.quantity) <=
              int.parse(med.refillThreshold)) {
            return ListTile(
              leading: const Icon(
                Icons.warning,
                color: Colors.orange,
              ),
              title: Text(
                "${med.name} → Refill Soon",
              ),
            );
          }

          if (getExpiryStatus(med.expiryDate) ==
              "⚠ Expiring Soon") {
            return ListTile(
              leading: const Icon(
                Icons.access_time,
                color: Colors.deepOrange,
              ),
              title: Text(
                "${med.name} → Expiring Soon",
              ),
            );
          }

          if (getExpiryStatus(med.expiryDate) ==
              "❌ Expired") {
            return ListTile(
              leading: const Icon(
                Icons.cancel,
                color: Colors.red,
              ),
              title: Text(
                "${med.name} → Expired",
              ),
            );
          }

          return const SizedBox();
        }).toList(),
      ],
    ),
  ),
),
            const SizedBox(height: 15),

            // AI Insights
            Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
  "Priority Queue",
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),

        const SizedBox(height: 15),
if (medicines.every((med) =>
    getExpiryStatus(med.expiryDate) == "✅ Safe" &&
    int.parse(med.quantity) >
        int.parse(med.refillThreshold)))
  const ListTile(
    leading: Icon(
      Icons.check_circle,
      color: Colors.green,
    ),
    title: Text(
      "No critical medicines",
    ),
  ),

...medicines.map((med) {

  if (getExpiryStatus(med.expiryDate) ==
      "❌ Expired") {
    return ListTile(
      leading: const Icon(
        Icons.priority_high,
        color: Colors.red,
      ),
      title: Text(
        "Priority 1 → ${med.name}",
      ),
      subtitle: const Text(
        "Expired Medicine",
      ),
    );
  }

  if (getExpiryStatus(med.expiryDate) ==
      "⚠ Expiring Soon") {
    return ListTile(
      leading: const Icon(
        Icons.warning,
        color: Colors.orange,
      ),
      title: Text(
        "Priority 2 → ${med.name}",
      ),
      subtitle: const Text(
        "Expiring Soon",
      ),
    );
  }

  if (int.parse(med.quantity) <=
      int.parse(med.refillThreshold)) {
    return ListTile(
      leading: const Icon(
        Icons.medication,
        color: Colors.blue,
      ),
      title: Text(
        "Priority 3 → ${med.name}",
      ),
      subtitle: const Text(
        "Refill Required",
      ),
    );
  }

  return const SizedBox();
}).toList(),
        
       
      ],
    ),
  ),
),
           // Caregiver Status
Card(
  elevation: 5,
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Column(
      children: [
        Icon(
          Icons.person,
          color: Colors.blue,
          size: 50,
        ),
        SizedBox(height: 10),
        const Text(
  "Caregiver Network",
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),
        const SizedBox(height: 15),

Text(
  "Connected Caregivers: $caregiverCount",
),

const SizedBox(height: 5),

Text(
  "Active Alerts: $alertsSent",
),

const SizedBox(height: 5),

const Text(
  "Notifications Enabled",
),
      ],
    ),
  ),
),      ],
    ),
  ),
),
    );
  }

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

 Widget buildDayBar(
      String day, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(day),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "${(progress * 100).toInt()}%",
          ),
        ],
      ),
    );
  }
}