import 'package:flutter/material.dart';

class HealthTipsScreen extends StatelessWidget {
  const HealthTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Tips"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: const [
            Card(
              child: ListTile(
                leading: Icon(Icons.water_drop, color: Colors.blue),
                title: Text("Drink at least 8 glasses of water daily"),
              ),
            ),
            SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(Icons.directions_walk, color: Colors.green),
                title: Text("Exercise for 30 minutes every day"),
              ),
            ),
            SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(Icons.bedtime, color: Colors.indigo),
                title: Text("Sleep 7-8 hours every night"),
              ),
            ),
            SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(Icons.restaurant, color: Colors.orange),
                title: Text("Eat healthy and balanced meals"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}