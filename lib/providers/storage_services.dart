import '../models/reminder_model.dart';

class StorageService {
  // In-memory storage untuk saat ini
  static Map<String, String> _storage = {};

  static Future<void> saveReminder(ReminderModel reminder) async {
    _storage["reminder"] = reminder.toJson();
    print('Reminder saved: $reminder');
    // TODO: Implement actual persistent storage
  }

  static Future<ReminderModel?> getReminder() async {
    String? data = _storage["reminder"];

    if (data == null) return null;

    return ReminderModel.fromJson(data);
  }
}