import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';


class AddWorkoutPage extends StatefulWidget {
  const AddWorkoutPage({super.key});

  @override
  State<AddWorkoutPage> createState() => _AddWorkoutPageState();
}

class _AddWorkoutPageState extends State<AddWorkoutPage> {
  static const Color primaryMaroon = Color(0xFF7B1E1E);
  static const Color darkBlack = Color(0xFF0F0F0F);
  static const Color cardBlack = Color(0xFF1C1C1C);

  final nameCtrl = TextEditingController();
  final setCtrl = TextEditingController();
  final repCtrl = TextEditingController();

  String selectedDay = "Monday";

  final days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ];

  Future<void> saveWorkout() async {
    if (nameCtrl.text.isEmpty ||
        setCtrl.text.isEmpty ||
        repCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua field wajib diisi")),
      );
      return;
    }

    await http.post(
      Uri.parse("http://10.0.2.2:8000/api/workouts"),
      body: {
        'name': nameCtrl.text,
        'day': selectedDay, // ✅ sekarang valid
        'sets': setCtrl.text,
        'reps': repCtrl.text,
      },
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBlack,
      appBar: AppBar(
        backgroundColor: primaryMaroon,
        title: const Text(
          "tambah latihan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBlack,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _inputField(
                controller: nameCtrl,
                label: "Nama Latihan",
                icon: Icons.fitness_center,
              ),
              const SizedBox(height: 16),

              // ✅ WORKOUT DAY
              DropdownButtonFormField<String>(
                value: selectedDay,
                dropdownColor: cardBlack,
                items: days
                    .map(
                      (d) => DropdownMenuItem(
                        value: d,
                        child: Text(
                          d,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    selectedDay = val!;
                  });
                },
                decoration: InputDecoration(
                  labelText: "Hari Latihan",
                  labelStyle: const TextStyle(color: Colors.white70),
                  prefixIcon:
                      const Icon(Icons.calendar_today, color: primaryMaroon),
                  filled: true,
                  fillColor: darkBlack,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),
              _inputField(
                controller: setCtrl,
                label: "Sets",
                icon: Icons.repeat,
                keyboard: TextInputType.number,
                numbersOnly: true, 
              ),
                            const SizedBox(height: 16),
                            _inputField(
                controller: repCtrl,
                label: "Reps",
                icon: Icons.confirmation_number,
                keyboard: TextInputType.number,
                numbersOnly: true, 
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryMaroon,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: saveWorkout,
                  child: const Text(
                    "SIMPAN LATIHAN",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboard = TextInputType.text,
    bool numbersOnly = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      inputFormatters: numbersOnly
          ? [FilteringTextInputFormatter.digitsOnly]
          : [],
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: primaryMaroon),
        filled: true,
        fillColor: darkBlack,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
