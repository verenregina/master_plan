import 'package:flutter/material.dart';
import './views/plan_screen.dart';
import './models/data_layer.dart';
import './views/plan_creator_screen.dart';

void main() => runApp(const MasterPlanApp());

class MasterPlanApp extends StatelessWidget {
  const MasterPlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return PlanProvider(
      notifier: ValueNotifier<List<Plan>>(const []), // 🔹 Sekarang menampung List<Plan>
      child: MaterialApp(
        title: 'State management app',
        theme: ThemeData(
          primarySwatch: Colors.blue, // 🔹 Warna tema baru (biru)
        ),
        home: const PlanCreatorScreen(), // 🔹 Halaman utama tetap PlanScreen
      ),
    );
  }
}
