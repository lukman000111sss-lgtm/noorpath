
import 'package:flutter/material.dart';

void main() {
  runApp(const NoorPathApp());
}

class NoorPathApp extends StatefulWidget {
  const NoorPathApp({super.key});

  @override
  State<NoorPathApp> createState() => _NoorPathAppState();
}

class _NoorPathAppState extends State<NoorPathApp> {
  bool isBangla = true;

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF0F6B4E);
    const gold = Color(0xFFC59B27);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NoorPath',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: emerald,
          primary: emerald,
          secondary: gold,
        ),
      ),
      home: NoorPathHome(
        isBangla: isBangla,
        onToggleLanguage: () {
          setState(() => isBangla = !isBangla);
        },
      ),
    );
  }
}

class NoorPathHome extends StatefulWidget {
  final bool isBangla;
  final VoidCallback onToggleLanguage;

  const NoorPathHome({
    super.key,
    required this.isBangla,
    required this.onToggleLanguage,
  });

  @override
  State<NoorPathHome> createState() => _NoorPathHomeState();
}

class _NoorPathHomeState extends State<NoorPathHome> {
  int tasbihCount = 0;

  final List<Map<String, dynamic>> ibadahList = [
    {'bn': '৫ ওয়াক্ত সালাত', 'en': '5 Daily Prayers', 'done': false},
    {'bn': 'কুরআন তিলাওয়াত', 'en': 'Quran Recitation', 'done': false},
    {'bn': 'সকাল-সন্ধ্যার দোয়া', 'en': 'Morning & Evening Dua', 'done': false},
  ];

  void _openPage(String title, Widget body) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: body,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bn = widget.isBangla;
    final primary = Theme.of(context).colorScheme.primary;
    final secondary = Theme.of(context).colorScheme.secondary;

    final items = [
      {
        'title': bn ? 'কুরআন' : 'Quran',
        'sub': bn ? 'সূরা ও অর্থ' : 'Surahs & Meaning',
        'icon': Icons.menu_book_rounded,
        'page': Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              bn
                  ? 'সূরা আল-ফাতিহা\nসকল প্রশংসা আল্লাহ তাআলার জন্য, যিনি বিশ্বজগতের রব।'
                  : 'Surah Al-Fatihah\nAll praise is due to Allah, Lord of the worlds.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      },
      {
        'title': bn ? 'নামাজের সময়' : 'Prayer Times',
        'sub': bn
            ? 'ফজর, যোহর, আসর, মাগরিব, ইশা'
            : 'Daily Salah Schedule',
        'icon': Icons.access_time_filled_rounded,
        'page': ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              title: Text(bn ? 'ফজর' : 'Fajr'),
              trailing: const Text('05:05 AM'),
            ),
            ListTile(
              title: Text(bn ? 'যোহর' : 'Dhuhr'),
              trailing: const Text('11:52 AM'),
            ),
            ListTile(
              title: Text(bn ? 'আসর' : 'Asr'),
              trailing: const Text('03:45 PM'),
            ),
            ListTile(
              title: Text(bn ? 'মাগরিব' : 'Maghrib'),
              trailing: const Text('05:12 PM'),
            ),
            ListTile(
              title: Text(bn ? 'ইশা' : 'Isha'),
              trailing: const Text('06:30 PM'),
            ),
          ],
        ),
      },
      {
        'title': bn ? 'কিবলা' : 'Qibla',
        'sub': bn ? 'কাবার দিক নির্দেশনা' : 'Kaaba Direction',
        'icon': Icons.explore_rounded,
        'page': Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.navigation_rounded,
                size: 84,
                color: primary,
              ),
              const SizedBox(height: 12),
              Text(
                bn ? 'কিবলা দিক: দক্ষিণ-পশ্চিম' : 'Qibla: South-West',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      },
      {
        'title': bn ? 'দোয়া ও হাদিস' : 'Dua & Hadith',
        'sub': bn ? 'দৈনিক দোয়া ও হাদিস' : 'Daily Supplications & Hadith',
        'icon': Icons.volunteer_activism_rounded,
        'page': ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                title: Text(
                  bn ? 'রাব্বি যিদনি ইলমা' : 'Rabbi Zidni Ilma',
                ),
                subtitle: Text(
                  bn
                      ? 'হে আমার রব! আমার জ্ঞান বৃদ্ধি করুন।'
                      : 'My Lord, increase me in knowledge.',
                ),
              ),
            ),
            Card(
              child: ListTile(
                title: Text(bn ? 'হাদিস' : 'Hadith'),
                subtitle: Text(
                  bn
                      ? 'কাজের ফলাফল নিয়তের ওপর নির্ভরশীল।'
                      : 'Actions are judged by intentions.',
                ),
              ),
            ),
          ],
        ),
      },
      {
        'title': bn ? 'তাসবিহ' : 'Tasbih',
        'sub': bn ? 'জিকির গণনা' : 'Dhikr Counter',
        'icon': Icons.fingerprint_rounded,
        'page': StatefulBuilder(
          builder: (context, setLocal) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$tasbihCount',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() => tasbihCount++);
                    setLocal(() {});
                  },
                  child: Text(bn ? 'গণনা করুন' : 'Count'),
                ),
              ],
            ),
          ),
        ),
      },
      {
        'title': bn ? 'ইবাদত ট্র্যাকার' : 'Ibadah Tracker',
        'sub': bn ? 'দৈনিক আমল তালিকা' : 'Daily Worship Checklist',
        'icon': Icons.check_circle_rounded,
        'page': StatefulBuilder(
          builder: (context, setLocal) => ListView.builder(
            itemCount: ibadahList.length,
            itemBuilder: (_, index) => CheckboxListTile(
              value: ibadahList[index]['done'] as bool,
              title: Text(
                bn
                    ? ibadahList[index]['bn'] as String
                    : ibadahList[index]['en'] as String,
              ),
              onChanged: (val) {
                setState(() {
                  ibadahList[index]['done'] = val ?? false;
                });
                setLocal(() {});
              },
            ),
          ),
        ),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(bn ? 'নূরপাথ • NoorPath' : 'NoorPath'),
        actions: [
          TextButton(
            onPressed: widget.onToggleLanguage,
            child: Text(bn ? 'EN' : 'বাংলা'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: secondary.withOpacity(0.6),
              ),
            ),
            child: Text(
              bn
                  ? 'আসসালামু আলাইকুম! নূরপাথ অ্যাপে আপনাকে স্বাগতম।'
                  : 'Assalamu Alaikum! Welcome to NoorPath.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...items.map(
            (m) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  m['icon'] as IconData,
                  color: primary,
                ),
                title: Text(m['title'] as String),
                subtitle: Text(m['sub'] as String),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _openPage(
                    m['title'] as String,
                    m['page'] as Widget,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
