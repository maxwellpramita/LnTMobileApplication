import 'package:flutter/material.dart';
import '../models/health_data.dart';

class StepsTrackerScreen extends StatelessWidget {
  final List<HealthData> data;
  final Function(HealthData) onAdd;
  final Function(DateTime, double) onUpdate;
  final Function(int) onDelete;
  final bool Function(DateTime) checkDate;

  const StepsTrackerScreen({super.key, required this.data, required this.onAdd, required this.onUpdate, required this.onDelete, required this.checkDate});

  String getStatus(double val) {
    if (val < 4000) return "Bad";
    if (val <= 8000) return "Average";
    return "Good";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Steps Tracker")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openDialog(context),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];
          return ListTile(
            title: Text("${item.value.toInt()} Steps (${getStatus(item.value)})"),
            subtitle: Text(item.formattedDate),
            trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => onDelete(index)),
            onTap: () => _openDialog(context, existing: item),
          );
        },
      ),
    );
  }

  void _openDialog(BuildContext context, {HealthData? existing}) {
    final controller = TextEditingController(text: existing?.value.toInt().toString() ?? "");
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? "Add Data" : "Edit Data"),
        content: TextField(controller: controller, keyboardType: TextInputType.number),
        actions: [
          ElevatedButton(
            onPressed: () {
              double val = double.tryParse(controller.text) ?? 0;
              if (existing == null) {
                if (checkDate(DateTime.now())) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Hanya boleh 1 data per hari!")));
                } else {
                  onAdd(HealthData(date: DateTime.now(), value: val));
                }
              } else {
                onUpdate(existing.date, val);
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