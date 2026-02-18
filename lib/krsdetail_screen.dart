import 'package:flutter/material.dart';

class KrsDetailScreen extends StatelessWidget {
  final List<String> courses;
  final int totalCredits;
  const KrsDetailScreen(this.courses, this.totalCredits, {super.key});
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("KRS Summary")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Selected Courses:",
                style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            for (String course in courses)
              Text(course, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text(
              "Total Credits: $totalCredits",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              child: const Text("Back"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}