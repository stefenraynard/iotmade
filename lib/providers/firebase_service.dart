import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref('/health_band');

  // Callback for received data
  Function(double bpm, double spo2, bool fall)? onDataReceived;

  // Listen to real-time updates from ESP32S3
  void startListening() {
    _dbRef.onValue.listen((DatabaseEvent event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data != null) {
        double bpm = (data['bpm'] ?? 0).toDouble();
        double spo2 = (data['spo2'] ?? 0).toDouble();
        bool fall = data['fall_detected'] ?? false;

        onDataReceived?.call(bpm, spo2, fall);
      }
    });
  }

  // Get one-time reading
  Future<Map<String, dynamic>> getLatestData() async {
    final snapshot = await _dbRef.get();
    if (snapshot.exists) {
      final data = snapshot.value as Map<dynamic, dynamic>;
      return {
        'bpm': (data['bpm'] ?? 0).toDouble(),
        'spo2': (data['spo2'] ?? 0).toDouble(),
        'fall_detected': data['fall_detected'] ?? false,
        'timestamp': data['timestamp'] ?? 0,
      };
    }
    return {'bpm': 0.0, 'spo2': 0.0, 'fall_detected': false};
  }

  // Stop listening
  void stopListening() {
    _dbRef.onDisconnect();
  }
}
