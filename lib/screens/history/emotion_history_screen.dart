import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../core/constants.dart';
import '../../models/stress_model.dart';


class EmotionHistoryScreen extends StatefulWidget {
  const EmotionHistoryScreen({super.key});

  @override
  State<EmotionHistoryScreen> createState() => _EmotionHistoryScreenState();
}

class _EmotionHistoryScreenState extends State<EmotionHistoryScreen> {
  String _selectedTab = 'Hari'; 
  late Map<String, List<StressLevel>> _allChartData;

  // --- State Baru untuk Mengelola Tanggal ---
  late DateTime _currentDate;
  late DateTime _currentPeriodStart; 

  // Mendefinisikan label X-axis secara manual
  final List<String> _timeLabelsHari = ['12 a.m', '4 a.m', '8 a.m', '12 p.m', '4 p.m', '8 p.m', '12 p.m*'];
  final List<String> _timeLabelsMinggu = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
  final List<String> _timeLabelsBulan = ['Wk 1', 'Wk 2', 'Wk 3', 'Wk 4'];

  @override
  void initState() {
    super.initState();
    _allChartData = getDummyChartData();
    // Inisialisasi tanggal ke hari ini
    _currentDate = DateTime.now(); 
    _currentPeriodStart = _getPeriodStart(_currentDate, _selectedTab);
  }

  // --- FUNGSI PEMBANTU TANGGAL ---

  // Menentukan tanggal awal periode (Minggu: Senin pertama; Bulan: Tanggal 1)
  DateTime _getPeriodStart(DateTime date, String period) {
    if (period == 'Hari') return date;
    if (period == 'Minggu') {
      // Menggunakan weekday 1 (Senin)
      return date.subtract(Duration(days: date.weekday - 1)); 
    }
    // 'Bulan'
    return DateTime(date.year, date.month, 1);
  }

  // judul periode 
  String _getPeriodTitle() {
    
    if (_selectedTab == 'Hari') {
      return DateFormat('EEEE, d MMMM', 'id').format(_currentDate);
    } 
    
    if (_selectedTab == 'Minggu') {
      final weekEnd = _currentPeriodStart.add(const Duration(days: 6));
      final DateFormat formatter = DateFormat('d MMMM', 'id');
      return '${formatter.format(_currentPeriodStart)} - ${formatter.format(weekEnd)}';
    } 
    
    // 'Bulan'
    return DateFormat('MMMM yyyy', 'id').format(_currentPeriodStart);
  }

  // --- FUNGSI NAVIGASI PERIODE ---
  void _navigatePeriod(bool forward) {
    setState(() {
      int delta = forward ? 1 : -1;
      
      if (_selectedTab == 'Hari') {
        _currentDate = _currentDate.add(Duration(days: delta));
        
      } else if (_selectedTab == 'Minggu') {
        _currentDate = _currentDate.add(Duration(days: delta * 7));
        
      } else if (_selectedTab == 'Bulan') {
        _currentDate = DateTime(_currentDate.year, _currentDate.month + delta, _currentDate.day);
      }
      
      // Hitung ulang awal periode
      _currentPeriodStart = _getPeriodStart(_currentDate, _selectedTab);
      
      // Catatan: Jika ini adalah aplikasi nyata, di sini Anda akan memanggil API
      // untuk memuat data chart baru berdasarkan _currentDate atau _currentPeriodStart.
    });
  }


  // --- Widget Tab Button ---
  Widget _buildTabButton(String title) {
    bool isSelected = _selectedTab == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = title;
          // Set tanggal awal periode saat tab berubah
          _currentPeriodStart = _getPeriodStart(_currentDate, title); 
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade300,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // --- Widget Chart Area ---
  Widget _buildChartArea() {
    final rawData = _allChartData[_selectedTab] ?? [];
    final bool isGrouped = _selectedTab == 'Hari';
    final List<String> labels = isGrouped 
        ? _timeLabelsHari 
        : (_selectedTab == 'Minggu' ? _timeLabelsMinggu : _timeLabelsBulan);
    
    List<BarChartGroupData> barGroups = [];
    
    for (int i = 0; i < labels.length; i++) {
      String label = labels[i];
      
      List<StressLevel> categoryData = rawData.where((d) => 
        isGrouped 
        ? d.time == label 
        : d.time.replaceAll('*', '') == label.replaceAll('*', '')
      ).toList();
      
      if (categoryData.isEmpty) {
        barGroups.add(BarChartGroupData(x: i, barRods: []));
        continue;
      }

      List<BarChartRodData> rods = [];
      
      if (isGrouped) {
        rods.add(BarChartRodData(
          toY: categoryData.isNotEmpty ? categoryData[0].level : 0,
          color: categoryData.isNotEmpty ? categoryData[0].color : kPrimaryBlue,
          width: 8,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(3), topRight: Radius.circular(3)),
        ));
        rods.add(BarChartRodData(
          toY: categoryData.length > 1 ? categoryData[1].level : 0,
          color: categoryData.length > 1 ? categoryData[1].color : kSecondaryBlue,
          width: 8,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(3), topRight: Radius.circular(3)),
        ));
      } else {
        rods.add(BarChartRodData(
          toY: categoryData[0].level,
          color: categoryData[0].color,
          width: 16,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(3), topRight: Radius.circular(3)),
        ));
      }

      barGroups.add(BarChartGroupData(x: i, barRods: rods));
    }
    
    double maxY = 20.0; 
    
    return SizedBox(
      height: 250,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0.0),
        child: BarChart(
          BarChartData(
            barTouchData: BarTouchData(enabled: false), 
            titlesData: FlTitlesData(
              show: true,
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    if (value.toInt() >= 0 && value.toInt() < labels.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          labels[value.toInt()].replaceAll('*', ''), 
                          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                        ),
                      );
                    }
                    return const Text('');
                  },
                  reservedSize: 30,
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 4,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) {
                    if (value == 0) return const Text('0', style: TextStyle(fontSize: 10, color: Colors.grey));
                    return Text('${(value * 100).toInt()}', style: TextStyle(fontSize: 10, color: Colors.grey.shade600));
                  },
                ),
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (value) {
                if (value % 4 == 0) {
                  return FlLine(
                    color: Colors.grey.shade300,
                    strokeWidth: 1,
                    dashArray: [4, 4],
                  );
                }
                return const FlLine(strokeWidth: 0);
              },
            ),
            borderData: FlBorderData(
              show: true,
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade300, width: 1), 
                left: const BorderSide(color: Colors.transparent), 
                top: const BorderSide(color: Colors.transparent),
                right: const BorderSide(color: Colors.transparent),
              ),
            ),
            barGroups: barGroups,
            groupsSpace: isGrouped ? 20 : 30, 
            alignment: BarChartAlignment.spaceAround,
            maxY: maxY,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Riwayat Emosi',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            }),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Tab Selection
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildTabButton('Hari'),
                  const SizedBox(width: 8),
                  _buildTabButton('Minggu'),
                  const SizedBox(width: 8),
                  _buildTabButton('Bulan'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2. Date/Header Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Tombol Mundur
                  GestureDetector(
                    onTap: () => _navigatePeriod(false),
                    child: const Icon(Icons.arrow_back_ios, size: 16, color: Colors.grey),
                  ),
                  
                  Column(
                    children: [
                      // Teks Tanggal Dinamis
                      Text(
                        _getPeriodTitle(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Tingkat Stress',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  
                  // Tombol Maju
                  GestureDetector(
                    onTap: () => _navigatePeriod(true),
                    child: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Chart Area
            _buildChartArea(),
          ],
        ),
      ),
    );
  }
}