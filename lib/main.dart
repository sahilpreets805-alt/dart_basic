import 'package:flutter/material.dart';

void main() => runApp
  (const MaterialApp(
    home: HomePage())
);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  final number = TextEditingController();
  final grade = TextEditingController();
  String result = "";

  void runProgram() {
    int n = int.tryParse(number.text) ?? 0;
    String g = grade.text.toUpperCase();

    String output = "Number: $n\n";
    output += "n + 5 = ${n + 5}\n";

    if (n > 0) {
      output += "Positive\n";
    } else if (n < 0) {
      output += "Negative\n";
    } else {
      output += "Zero\n";
    }

    switch (g) {
      case "A":
        output += "Excellent\n";
        break;
      case "B":
        output += "Good\n";
        break;
      default:
        output += "Average\n";
    }
    output += "For: ";
    for (int i = 1; i <= 5; i++) {
      output += "$i ";
    }
    output += "\nWhile: ";
    int i = 1;
    while (i <= 5) {
      output += "$i ";
      i++;
    }
    output += "\nDo-While: ";
    int j = 1;
    do {
      output += "$j ";
      j++;
    } while (j <= 5);
    setState(() => result = output);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dart Basics")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: number,
              decoration: const InputDecoration(labelText: "Number"),
            ),
            TextField(
              controller: grade,
              decoration: const InputDecoration(labelText: "Grade (A/B/C)"),
            ),
            ElevatedButton(
              onPressed: runProgram,
              child: const Text("Run"),
            ),
            const SizedBox(height: 20),
            Text(result),
          ],
        ),
      ),
    );
  }
}