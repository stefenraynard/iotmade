import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Dummy data
    List<int> bpmData = [70, 90, 110, 85, 95, 88];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "24H History",
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          children: [

            // Simple chart replacement
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'BPM History Chart',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: ListView.builder(
                        itemCount: bpmData.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text('Hour $index: ${bpmData[index]} BPM'),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    height: 20,
                                    color: Colors.blue,
                                    width: (bpmData[index] / 120 * 100),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            const Text(
              "Min BPM: 70\nMax BPM: 110",
            ),
          ],
        ),
      ),
    );
  }
}