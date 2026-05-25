import 'package:flutter/material.dart';
import '../providers/firebase_service.dart';
import '../models/reminder_model.dart';
import '../providers/storage_services.dart';

import 'history_page.dart';
import 'reminder_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirebaseService _firebaseService = FirebaseService();
  double _bpm = 0;
  double _spo2 = 0;
  bool _fallDetected = false;

  ReminderModel? reminder;

  @override
  void initState() {
    super.initState();
    _firebaseService.onDataReceived = (bpm, spo2, fall) {
      setState(() {
        _bpm = bpm;
        _spo2 = spo2;
        _fallDetected = fall;
      });
    };
    _firebaseService.startListening();
  }
   Future loadReminder() async {
    reminder = await StorageService.getReminder();

    setState(() {});
  }
  Widget infoCard(
    String title,
    String value,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(title),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Band"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Row(
              children: [
                Expanded(
                  child: infoCard(
                    "BPM",
                    "$_bpm",
                  ),
                ),

                Expanded(
                  child: infoCard(
                    "SpO2",
                    "$_spo2%",
                  ),
                ),
              ],
            ),

            infoCard(
              "Emergency",
              _fallDetected ? "FALL DETECTED" : "SAFE",
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: reminder == null
                    ? const Text("No Reminder")
                    : Column(
                        children: [
                          Text(reminder!.medicine),
                          Text(reminder!.time),
                          Text(
                            reminder!.days.join(", "),
                          )
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const ReminderScreen(),
                  ),
                );

                loadReminder();
              },

              child: const Text(
                "Medicine Reminder",
              ),
            ),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HistoryScreen(),
                  ),
                );
              },

              child: const Text(
                "History",
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firebaseService.stopListening();
    super.dispose();
  }
}
