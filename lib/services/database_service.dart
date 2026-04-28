
import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import '../models/incubator_data.dart';

class DatabaseService {
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  // Stream controller and timer to track the ACTUAL ESP32 status
  final StreamController<String> _statusController = StreamController<String>.broadcast();
  Timer? _heartbeatTimer;

  static final DatabaseService _instance = DatabaseService._internal();

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal() {
    // 1. Start with an initial state of offline
    _statusController.add('offline');

    // 2. Listen to the sensor data node directly for heartbeat tracking
    _incubatorRef.child('sensorData').onValue.listen((event) {
      if (event.snapshot.value != null) {
        // --- HEARTBEAT LOGIC ---
        _statusController.add('online');
        _heartbeatTimer?.cancel();
        
        // Set a timeout. If the ESP32 stops sending data for 60 seconds 
        // (power outage, wifi drop), it will be flagged as offline.
        _heartbeatTimer = Timer(const Duration(seconds: 60), () {
          _statusController.add('offline');
        });
      }
    });
  }

  /// Reference to the incubator root node.
  DatabaseReference get _incubatorRef => _db.ref('incubator');

  // ── SENSOR DATA (real-time stream) ──

  Stream<IncubatorData> get sensorDataStream {
    return _incubatorRef.child('sensorData').onValue.map((event) {
      if (event.snapshot.value != null) {
        return IncubatorData.fromMap(
          event.snapshot.value as Map<dynamic, dynamic>,
        );
      }
      return IncubatorData();
    });
  }

  // ── SETTINGS ──

  Stream<IncubatorSettings> get settingsStream {
    return _incubatorRef.child('settings').onValue.map((event) {
      if (event.snapshot.value != null) {
        return IncubatorSettings.fromMap(
          event.snapshot.value as Map<dynamic, dynamic>,
        );
      }
      return IncubatorSettings();
    });
  }

  Future<void> updateSetting(String key, dynamic value) async {
    await _incubatorRef.child('settings/$key').set(value);
  }

  Future<void> setTargetTemp(double temp) async {
    await updateSetting('targetTemp', temp);
  }

  Future<void> setTargetHumidity(double humidity) async {
    await updateSetting('targetHumidity', humidity);
  }

  Future<void> setEggTurning(bool enabled) async {
    await updateSetting('eggTurning', enabled);
  }

  Future<void> setIncubationDay(int day) async {
    await updateSetting('incubationDay', day);
  }

  // ── MANUAL OVERRIDES ──

  Future<void> setManualOverride(String device, bool state) async {
    await _incubatorRef.child('manualOverride/$device').set(state);
  }

  // ── STATUS ──

  Stream<String> get statusStream => _statusController.stream;

  // ── HISTORY (for charts) ──

  Future<List<HistoryEntry>> getHistory({int limit = 50}) async {
    final snapshot = await _incubatorRef
        .child('history')
        .orderByKey()
        .limitToLast(limit)
        .get();

    if (snapshot.value == null) return [];

    final map = snapshot.value as Map<dynamic, dynamic>;
    final entries = <HistoryEntry>[];

    map.forEach((key, value) {
      if (value is Map) {
        entries.add(HistoryEntry.fromMap(value));
      }
    });

    entries.sort((a, b) => (a.ts ?? 0).compareTo(b.ts ?? 0));
    return entries;
  }

  Stream<List<HistoryEntry>> get historyStream {
    return _incubatorRef
        .child('history')
        .orderByKey()
        .limitToLast(30)
        .onValue
        .map((event) {
          if (event.snapshot.value == null) return <HistoryEntry>[];

          final map = event.snapshot.value as Map<dynamic, dynamic>;
          final entries = <HistoryEntry>[];

          map.forEach((key, value) {
            if (value is Map) {
              entries.add(HistoryEntry.fromMap(value));
            }
          });

          entries.sort((a, b) => (a.ts ?? 0).compareTo(b.ts ?? 0));
          return entries;
        });
  }



  Future<void> setStartDate(DateTime date) async {
    // Save as a Unix timestamp (milliseconds since epoch) so it's easy to read
    await updateSetting('startDate', date.millisecondsSinceEpoch);
  }

}