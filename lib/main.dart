import 'package:flutter/material.dart';
import 'package:myapps/chip_widget.dart';
import 'package:myapps/data/quest_data.dart';
import 'package:myapps/header_widget.dart';
import 'package:myapps/pages/login_page.dart';
import 'package:myapps/quest_widget.dart';

void main() {
  runApp(
    MaterialApp(
      title: "Adventure Guild",
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: (data) {
        if (data.name == '/') {
          if (data.arguments == null || data.arguments is! Map) {
            return MaterialPageRoute(builder: (context) => const LoginPage());
          }
          final args = Map<String, dynamic>.from(data.arguments as Map);
          return MaterialPageRoute(builder: (context) => HomePage(userData: args));
        }
        return null;
      },
    ),
  );
}

class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;
  const HomePage({super.key, required this.userData});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final String name = widget.userData['name'] ?? '';
    final int level = int.tryParse(widget.userData['level'] ?? '1') ?? 1;
    final String rank = widget.userData['rank'] ?? 'F';
    final String job = widget.userData['job'] ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFEEF5F5),
      appBar: AppBar(
        title: const Text('Adventure Guild', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.lightBlue.shade100,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderWidget(name: name, job: job, level: level, rank: rank),
            const SizedBox(height: 12),
            Row(
              children: [
                ChipWidget(
                  icon: Icons.favorite,
                  label: 'HP',
                  value: 80,
                  backgroundColor: Colors.red,
                  borderColor: Colors.red,
                ),
                const SizedBox(width: 8),
                ChipWidget(
                  icon: Icons.shield,
                  label: 'Shield',
                  value: 100,
                  backgroundColor: Colors.blue,
                  borderColor: Colors.blue,
                ),
                const SizedBox(width: 8),
                ChipWidget(
                  icon: Icons.local_fire_department,
                  label: 'Damage',
                  value: 170,
                  backgroundColor: Colors.orange,
                  borderColor: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              "Today's Quest",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: questList.length,
                itemBuilder: (context, index) {
                  return QuestWidget(
                    quest: questList[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}