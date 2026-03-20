import 'package:flutter/material.dart';
import '../logic/calculations.dart';
import 'result_screen.dart';

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  final vugController = TextEditingController();
  final mazController = TextEditingController();
  final gasController = TextEditingController();

  double val(TextEditingController c) =>
      double.tryParse(c.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Калькулятор для розрахунку валових викидів шкідливих речовин у вигляді суспендованих твердих частинок")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFF1F8E9),
              Color(0xFFFFFDE7),
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            buildField("Донецьке газове вугілля марки ГР (т)", vugController),
            buildField("Високосірчастий мазут марки (т)", mazController),
            buildField("Природний газ із газопроводу Уренгой-Ужгород (м³)", gasController),

            const SizedBox(height: 25),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF90CAF9),
                foregroundColor: Colors.black87,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                final result = Calculations.calculate(
                  masaVug: val(vugController),
                  masaMaz: val(mazController),
                  masaGas: val(gasController),
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResultScreen(result: result),
                  ),
                );
              },
              child: const Text("Розрахувати"),
            )
          ],
        ),
      ),
    );
  }

  Widget buildField(String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}