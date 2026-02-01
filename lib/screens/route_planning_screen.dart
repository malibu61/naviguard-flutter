import 'package:flutter/material.dart';
import '../widgets/map/map_view.dart';

// Bu ekran home_screen ile aynı, ileride özelleştirilebilir
class RoutePlanningScreen extends StatelessWidget {
  const RoutePlanningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rota Planlama'),
      ),
      body: const Row(
        children: [
          Expanded(child: MapView()),
        ],
      ),
    );
  }
}
