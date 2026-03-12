import 'package:flutter/material.dart';
import '../models/health_data.dart';
import '../widgets/stat_card.dart';

class HomeScreen extends StatelessWidget {
  final List<HealthData> steps;
  final List<HealthData> water;

  const HomeScreen({super.key, required this.steps, required this.water});

  @override
  Widget build(BuildContext context) {
    double totalSteps = steps.fold(0, (sum, item) => sum + item.value);
    double totalWater = water.fold(0, (sum, item) => sum + item.value);

    return Scaffold(
      appBar: AppBar(title: const Text("Fitness Summary"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [

            StatCard(
              title: "Total Steps",
              value: "${totalSteps.toInt()} steps",
              color: Colors.orange,
              icon: Icons.directions_walk,
            ),
            const SizedBox(height: 20),
            StatCard(
              title: "Total Water Intake",
              value: "${totalWater.toStringAsFixed(1)} Liters",
              color: Colors.blue,
              icon: Icons.local_drink,
            ),
            const SizedBox(height: 30),
            const Text(
              "Keep it up! Consistency is key.",
              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
