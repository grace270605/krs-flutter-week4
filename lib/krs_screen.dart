import 'package:flutter/material.dart';
import 'krsdetail_screen.dart';

class KrsScreen extends StatefulWidget {
  const KrsScreen({super.key});
  @override
  State<KrsScreen> createState() => _KrsScreenState();
}
class _KrsScreenState extends State<KrsScreen> {
  int totalmatkul = 0;
  List<String> pilihanmatkul = [];
  void addCourse(String courseName, int credit) {
    setState(() {
      pilihanmatkul.add(courseName);
      totalmatkul += credit;
    });
  }
  void removeCredit() {
    setState(() {
      if (totalmatkul > 0) {
        totalmatkul -= 1;
      }
    });
  }
  void openSummary() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            KrsDetailScreen(pilihanmatkul, totalmatkul),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KRS")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(35),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Pilih Matakuliah:",
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              if (pilihanmatkul.isEmpty)
                const Text(
                  "Belum ada mata kuliah dipilih",
                  textAlign: TextAlign.center,
                )
              else
                Column(
                  children: [
                    for (String course in pilihanmatkul)
                      Text(
                        course,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 18),
                      ),
                  ],
                ),

              const SizedBox(height: 20),
              Text(
                "Total Matakuliah: $totalmatkul",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  addCourse("Production and Operation Management", 3);
                },
                child: const Text("POM (3 SKS)"),
              ),

              ElevatedButton(
                onPressed: () {
                  addCourse("Database", 3);
                },
                child: const Text("Database (3 SKS)"),
              ),
              ElevatedButton(
                onPressed: () {
                  addCourse("Data Structure", 2);
                },
                child: const Text("Data Structure (2 SKS)"),
              ),

              ElevatedButton(
                onPressed: () {
                  addCourse("Accounting", 3);
                },
                child: const Text("Accounting (3 SKS)"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: removeCredit,
                child: const Text("Hapus 1 Credit"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlueAccent,
                  foregroundColor: Colors.black,
                ),
                onPressed: openSummary,
                child: const Text("Lihat Ringkasan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
