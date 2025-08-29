import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double totalIntakeGoal = 0;
  final double waterLimit = 5000;

  double progress = 0;

  void handleValue(int value) {
    setState(() {
      if (totalIntakeGoal < waterLimit) {
        totalIntakeGoal += value;
        if (totalIntakeGoal > waterLimit) {
          totalIntakeGoal = waterLimit;
        }
      }

      progress = totalIntakeGoal / waterLimit;
      if (progress > 1) progress = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    int percentage = (progress * 100).toInt();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          "Water Tracker",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Intake display box
            Padding(
              padding: const EdgeInsets.all(40),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.4),
                      blurRadius: 12,
                      spreadRadius: 1,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Today's Intake",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    Text(
                      "${totalIntakeGoal.toStringAsFixed(0)} ml",
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Circular Progress Indicator
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(100), // ফাঁকা জায়গা
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 10, // মোটা রিং
                      color: Colors.blueAccent,
                      backgroundColor: Colors.grey[300],
                      // trackGap: 500,
                    ),
                  ),
                  Text(
                    "$percentage%",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),


            const Spacer(),

            // Buttons to add water
            Wrap(
              direction: Axis.vertical,
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => handleValue(500),
                  child: const Text("500 ml"),
                ),
                ElevatedButton(
                  onPressed: () => handleValue(1000),
                  child: const Text("1000 ml"),
                ),
                ElevatedButton(
                  onPressed: () => handleValue(1500),
                  child: const Text("1500 ml"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
