import 'package:flutter/material.dart';

void main() {
  runApp(const KebabFinderApp());
}

class KebabFinderApp extends StatelessWidget {
  const KebabFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gliwice Kebab Finder',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const MapScreen(),
    );
  }
}

// --- MODEL DANYCH (Teraz zawiera też menu) ---
class KebabPlace {
  final String name;
  final double rating;
  final bool studentDiscount;
  final String menu; // Dodaliśmy menu!

  KebabPlace({
    required this.name, 
    required this.rating, 
    required this.studentDiscount, 
    required this.menu
  });
}

// --- BAZA DANYCH ---
class KebabService {
  List<KebabPlace> getMockKebabs() {
    return [
      KebabPlace(
        name: 'Alaturka', 
        rating: 4.8, 
        studentDiscount: true, 
        menu: '• Rollo małe - 18 zł\n• Mega Rollo - 25 zł\n• Kapsalon - 32 zł'
      ),
      KebabPlace(
        name: 'Się Kręci', 
        rating: 4.6, 
        studentDiscount: true, 
        menu: '• Pita - 20 zł\n• Talerz - 35 zł\n• Box - 22 zł'
      ),
      KebabPlace(
        name: 'Złoty Osioł', 
        rating: 4.2, 
        studentDiscount: false, 
        menu: '• Wege Rollo - 22 zł\n• Falafel Talerz - 28 zł\n• Frytki - 12 zł'
      ),
    ];
  }
}

// --- GŁÓWNY EKRAN (MAPA) ---
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool isStudent = false;
  double hungerLevel = 2.0;
  final KebabService _kebabService = KebabService();

  // Funkcja wywołująca osobne okienko z filtrami
  void _showPreferencesDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // StatefulBuilder jest potrzebny, by suwak animował się wewnątrz okienka
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('Twoje preferencje'),
              content: Column(
                mainAxisSize: MainAxisSize.min, // Okienko zajmuje tylko tyle miejsca, ile trzeba
                children: [
                  const Text('Jak bardzo jesteś głodny?'),
                  Slider(
                    value: hungerLevel,
                    min: 1,
                    max: 3,
                    divisions: 2,
                    activeColor: Colors.orange,
                    label: hungerLevel == 1 ? 'Lekko' : (hungerLevel == 2 ? 'Normalnie' : 'Wilczy głód!'),
                    onChanged: (value) {
                      setStateDialog(() => hungerLevel = value);
                      setState(() {}); // Aktualizuje też główny ekran za okienkiem
                    },
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    title: const Text('Jestem studentem'),
                    value: isStudent,
                    activeColor: Colors.orange,
                    onChanged: (value) {
                      setStateDialog(() => isStudent = value);
                      setState(() {});
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context), // Zamyka okienko
                  child: const Text('Zapisz', style: TextStyle(color: Colors.orange)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final allKebabs = _kebabService.getMockKebabs();

    return Scaffold(
      // GÓRNY PASEK
      appBar: AppBar(
        title: const Text('Mapa Kebabów Gliwice'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      
      // BOCZNY PASEK (Rozwijane Menu)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.fastfood, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text('Wszystkie Lokale', style: TextStyle(color: Colors.white, fontSize: 24)),
                ],
              ),
            ),
            // Generujemy listę kebabów z rozwijanym menu
            ...allKebabs.map((kebab) {
              return ExpansionTile(
                leading: const Icon(Icons.location_on, color: Colors.orange),
                title: Text(kebab.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Ocena: ${kebab.rating} ${kebab.studentDiscount ? "(Zniżki studenckie)" : ""}'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(kebab.menu, style: const TextStyle(fontSize: 16, height: 1.5)),
                    ),
                  ),
                ],
              );
            })
          ],
        ),
      ),

      // GŁÓWNA ZAWARTOŚĆ (Zaślepka Mapy)
      body: Container(
        color: Colors.blueGrey[50], // Kolor tła imitujący mapę
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.map_outlined, size: 120, color: Colors.grey[400]),
              const SizedBox(height: 20),
              const Text(
                'Tu pojawi się prawdziwa mapa Google',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),

      // PŁYWAJĄCY PRZYCISK W PRAWYM DOLNYM ROGU
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showPreferencesDialog,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.filter_list),
        label: const Text('Filtruj'),
      ),
    );
  }
}