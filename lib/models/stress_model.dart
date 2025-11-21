import 'package:flutter/material.dart';
import '../core/constants.dart';

class StressLevel {
  final String time; 
  final double level;
  final Color color;

  StressLevel(this.time, this.level, this.color);
}

Map<String, List<StressLevel>> getDummyChartData() {
  final dataHari = [
    // Waktu 12 a.m
    StressLevel('12 a.m', 1400, kPrimaryBlue),
    StressLevel('12 a.m', 1800, kSecondaryBlue),
    // Waktu 4 a.m
    StressLevel('4 a.m', 1100, kPrimaryBlue),
    StressLevel('4 a.m', 2000, kSecondaryBlue),
    // Waktu 8 a.m
    StressLevel('8 a.m', 1100, kPrimaryBlue),
    StressLevel('8 a.m', 1000, kSecondaryBlue),
    // Waktu 12 p.m
    StressLevel('12 p.m', 1100, kPrimaryBlue),
    StressLevel('12 p.m', 1600, kSecondaryBlue),
    // Waktu 4 p.m
    StressLevel('4 p.m', 600, kPrimaryBlue),
    StressLevel('4 p.m', 1200, kSecondaryBlue),
    // Waktu 8 p.m
    StressLevel('8 p.m', 1300, kPrimaryBlue),
    StressLevel('8 p.m', 1100, kSecondaryBlue),
    // Waktu 12 p.m*
    StressLevel('12 p.m*', 1150, kPrimaryBlue),
    StressLevel('12 p.m*', 1950, kSecondaryBlue),
  ];

  // Data Mingguan (Satu bar per hari)
  final dataMinggu = [
    StressLevel('Sen', 1000, kPrimaryBlue),
    StressLevel('Sel', 1500, kPrimaryBlue),
    StressLevel('Rab', 1200, kPrimaryBlue),
    StressLevel('Kam', 1700, kPrimaryBlue),
    StressLevel('Jum', 800, kPrimaryBlue),
    StressLevel('Sab', 1900, kPrimaryBlue),
    StressLevel('Min', 1400, kPrimaryBlue),
  ];

  // Data Bulanan (Satu bar per minggu)
  final dataBulan = [
    StressLevel('Wk 1', 1200, kSecondaryBlue),
    StressLevel('Wk 2', 1500, kSecondaryBlue),
    StressLevel('Wk 3', 1100, kSecondaryBlue),
    StressLevel('Wk 4', 1800, kSecondaryBlue),
  ];

  return {
    'Hari': dataHari
        .map((e) => StressLevel(e.time, e.level / 100, e.color))
        .toList(), // Skala / 100 agar mudah ditampilkan
    'Minggu': dataMinggu
        .map((e) => StressLevel(e.time, e.level / 100, e.color))
        .toList(),
    'Bulan': dataBulan
        .map((e) => StressLevel(e.time, e.level / 100, e.color))
        .toList(),
  };
}
