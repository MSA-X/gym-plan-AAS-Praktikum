import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'add_workout_page.dart';
import 'login_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String baseUrl = "http://10.0.2.2:8000/api/workouts";
  List workouts = [];
  String? expandedHari;


  static const Color primaryMaroon = Color(0xFF7B1E1E);
  static const Color darkBlack = Color(0xFF0F0F0F);
  static const Color cardBlack = Color(0xFF1C1C1C);

  String convertHari(String day) {
    switch (day) {
      case 'Monday':
        return 'Senin';
      case 'Tuesday':
        return 'Selasa';
      case 'Wednesday':
        return 'Rabu';
      case 'Thursday':
        return 'Kamis';
      case 'Friday':
        return 'Jumat';
      case 'Saturday':
        return 'Sabtu';
      case 'Sunday':
        return 'Minggu';
      default:
        return day;
    }
  }


  Future<void> fetchWorkouts() async {
    final res = await http.get(Uri.parse(baseUrl));
    if (res.statusCode == 200) {
      setState(() {
        workouts = jsonDecode(res.body);
      });
    }
  }

  Future<void> deleteWorkout(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
    fetchWorkouts();
  }

  @override
  void initState() {
    super.initState();
    fetchWorkouts();
  }

  Map<String, List> groupByDay(List workouts) {
    final Map<String, List> grouped = {};
    for (var w in workouts) {
      final day = w['day'] ?? 'Unknown';
      grouped.putIfAbsent(day, () => []);
      grouped[day]!.add(w);
    }
    return grouped;
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardBlack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            "Logout",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            "Apakah kamu yakin ingin keluar?",
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Batal",
                style: TextStyle(color: Colors.white70),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryMaroon,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text(
                "Logout",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
Widget build(BuildContext context) {
  final groupedWorkouts = groupByDay(workouts);

  return Scaffold(
    backgroundColor: darkBlack,
    floatingActionButton: FloatingActionButton(
      backgroundColor: primaryMaroon,
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddWorkoutPage()),
        );
        fetchWorkouts();
      },
      child: const Icon(Icons.add, color: Colors.white),
    ),
    body: CustomScrollView(
      slivers: [
        // 🔝 HEADER (BG METAL)
        SliverAppBar(
          expandedHeight: 100,
          pinned: true,
          backgroundColor: primaryMaroon,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () => _showLogoutDialog(context),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/metal_scratched.jpg',
                  fit: BoxFit.cover,
                ),
                Container(color: darkBlack.withOpacity(0.65)),

                // 🔥 TITLE BENAR-BENAR DI TENGAH
                Center(
                  child: Text(
                    "Rencana latihan Mingguan",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // 🔽 BODY (BG BEDA)
        SliverFillRemaining(
          child: Stack(
            children: [
              // 🖼️ BG BODY
              Positioned.fill(
                child: Opacity(
                  opacity: 0.12,
                  child: Image.asset(
                    'assets/images/home.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // 🌫️ OVERLAY BODY
              Positioned.fill(
                child: Container(
                  color: darkBlack.withOpacity(0.75),
                ),
              ),

              // 📄 KONTEN
              workouts.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada workout 💪",
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children:
                          groupedWorkouts.entries.map((entry) {
                      final day = entry.key;
                      final items = entry.value;
                      final isExpanded = expandedHari == day;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: cardBlack.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            // 🔽 HEADER HARI (BISA DITEKAN)
                            InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                setState(() {
                                  expandedHari = isExpanded ? null : day;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_today,
                                        color: primaryMaroon),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        convertHari(day).toUpperCase(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      isExpanded
                                          ? Icons.expand_less
                                          : Icons.expand_more,
                                      color: Colors.white70,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // 📄 LIST LATIHAN (MUNCUL SAAT EXPAND)
                            if (isExpanded)
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                child: Column(
                                  children: items.map((w) {
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 8),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: darkBlack.withOpacity(0.9),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                w['name'],
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                "${w['sets']} set × ${w['reps']} repetisi",
                                                style: const TextStyle(
                                                    color: Colors.white70),
                                              ),
                                            ],
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete,
                                                color: Colors.redAccent),
                                            onPressed: () =>
                                                deleteWorkout(w['id']),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        ),
                      );
                    }).toList(),
                    ),
            ],
          ),
        ),
      ],
    ),
  );
}

}
