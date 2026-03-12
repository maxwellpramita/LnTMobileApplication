import 'package:flutter/material.dart';
import '../models/health_data.dart';

class WaterIntakeScreen extends StatelessWidget {
  final List<HealthData> data;
  final Function(HealthData) onAdd;
  final bool Function(DateTime) checkDate;

  const WaterIntakeScreen({super.key, required this.data, required this.onAdd, required this.checkDate});

  String getStatus(double val) {
    if (val < 1.5) return "Bad";
    if (val <= 2.0) return "Average";
    return "Good";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Water Intake")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openDialog(context),
        child: const Icon(Icons.local_drink),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];
          return ListTile(
            title: Text("${item.value} L - ${getStatus(item.value)}"),
            subtitle: Text(item.formattedDate),
          );
        },
      ),
    );
  }

  void _openDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Add Water"),
        content: TextField(controller: controller, keyboardType: TextInputType.number),
        actions: [
          ElevatedButton(
            onPressed: () {
              double val = double.tryParse(controller.text) ?? 0;
              if (checkDate(DateTime.now())) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Hanya boleh 1 data air per hari!")));
              } else {
                onAdd(HealthData(date: DateTime.now(), value: val));
              }
              Navigator.pop(ctx);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }
}