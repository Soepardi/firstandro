class HistoryModel {
  final String time;       // contoh: "12:30", "08.00 AM"
  final int heartRate;     // 90
  final double spo2;       // 98.5
  final double temperature; // 36.7
  final int stressLevel;   // 0–100

  HistoryModel({
    required this.time,
    required this.heartRate,
    required this.spo2,
    required this.temperature,
    required this.stressLevel,
  });
}
List<HistoryModel> getDummyHistory() {
  return [
    HistoryModel(time: '08.00', heartRate: 90, spo2: 98, temperature: 36.5, stressLevel: 20),
    HistoryModel(time: '09.00', heartRate: 100, spo2: 97, temperature: 36.8, stressLevel: 40),
    HistoryModel(time: '10.00', heartRate: 120, spo2: 95, temperature: 37.0, stressLevel: 70),
  ];
}
