import 'package:flutter/material.dart';

void main() {
  runApp(const NoorPathApp());
}

class NoorPathApp extends StatelessWidget {
  const NoorPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NoorPath',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: false,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // FIX 1: age chilo final List> ibadahList = [
  // ekhon thik kora: List<Map<String, dynamic>>
  final List<Map<String, dynamic>> ibadahList = [
    {'title': 'Fajr Namaz', 'subtitle': 'Subhe Sadiq er por', 'done': false},
    {'title': 'Quran Tilawat', 'subtitle': '10 minit holeo poro', 'done': false},
    {'title': 'Zikir / Istighfar', 'subtitle': '100 bar Astaghfirullah', 'done': false},
    {'title': 'Dhuhr Namaz', 'subtitle': 'Jamat er sathe', 'done': false},
    {'title': 'Asr Namaz', 'subtitle': 'Somoy moto', 'done': false},
    {'title': 'Maghrib Namaz', 'subtitle': 'Somoy moto', 'done': false},
    {'title': 'Isha Namaz', 'subtitle': 'Ghum er age', 'done': false},
    {'title': 'Dua for Family', 'subtitle': 'Baba-Ma er jonno dua', 'done': false},
  ];

  @override
  Widget build(BuildContext context) {
    final Color primary = Colors.teal;
    final Color secondary = Colors.tealAccent;
    final int doneCount = ibadahList.where((e) => e['done'] == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('NoorPath - Ibadah Tracker'),
        backgroundColor: primary,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              // FIX 2: age chilo primary.withValues(alpha: 0.12)
              // Flutter 3.24.5 e withValues nai, tai withOpacity
              color: primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                // FIX 3: age chilo secondary.withValues(alpha: 0.6)
                color: secondary.withOpacity(0.6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ajker Progress',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('$doneCount / ${ibadahList.length} ta sesh hoise'),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: ibadahList.isEmpty ? 0 : doneCount / ibadahList.length,
                  backgroundColor: Colors.grey.shade300,
                  color: primary,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: ibadahList.length,
              itemBuilder: (context, index) {
                final item = ibadahList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: CheckboxListTile(
                    title: Text(item['title'].toString()),
                    subtitle: Text(item['subtitle'].toString()),
                    value: item['done'] as bool,
                    onChanged: (bool? value) {
                      setState(() {
                        ibadahList[index]['done'] = value ?? false;
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
