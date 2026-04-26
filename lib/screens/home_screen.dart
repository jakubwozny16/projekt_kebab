import 'package:flutter/material.dart';
import '../services/kebab_service.dart';
import '../models/kebab_place.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isStudent = false;
  double hungerLevel = 2.0;

  final KebabService _kebabService = KebabService();

  void _findMyKebab() {
    KebabPlace? result = _kebabService.findBestMatch(
      isStudent: isStudent,
      hungerLevel: hungerLevel.toInt(),
    );

    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Najlepszy dla Ciebie: ${result.name} (Ocena: ${result.rating})'),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gliwice Kebab Finder'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Jak bardzo jesteś głodny?', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 10),
            Slider(
              value: hungerLevel,
              min: 1,
              max: 3,
              divisions: 2,
              label: hungerLevel == 1 ? 'Lekko' : (hungerLevel == 2 ? 'Normalnie' : 'Umieram z głodu!'),
              onChanged: (value) {
                setState(() => hungerLevel = value);
              },
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text('Jestem studentem (szukam zniżek)'),
              value: isStudent,
              onChanged: (value) {
                setState(() => isStudent = value);
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _findMyKebab,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 20),
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: const Text('Znajdź mi Kebaba!'),
            ),
          ],
        ),
      ),
    );
  }
}