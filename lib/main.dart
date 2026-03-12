
import 'package:flutter/material.dart';
import 'models/health_data.dart';
import 'screens/home_screen.dart';
import 'screens/steps_screen.dart';
import 'screens/water_screen.dart';

void main() => runApp(const FitnessTrackerApp());

class FitnessTrackerApp extends StatelessWidget {
  const FitnessTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  List<HealthData> stepsList = [];
  List<HealthData> waterList = [];

  bool isDateExist(List<HealthData> list, DateTime date) {
    return list.any((element) => element.isSameDay(date));
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(steps: stepsList, water: waterList),
      StepsTrackerScreen(
        data: stepsList, 
        onAdd: (d) => setState(() => stepsList.add(d)),
        onUpdate: (oldDate, newValue) => setState(() => stepsList.firstWhere((e) => e.date == oldDate).value = newValue),
        onDelete: (index) => setState(() => stepsList.removeAt(index)),
        checkDate: (date) => isDateExist(stepsList, date),
      ),
      WaterIntakeScreen(
        data: waterList,
        onAdd: (d) => setState(() => waterList.add(d)),
        checkDate: (date) => isDateExist(waterList, date),
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.directions_walk), label: 'Steps'),
          BottomNavigationBarItem(icon: Icon(Icons.local_drink), label: 'Water'),
        ],
      ),
    );
  }
}