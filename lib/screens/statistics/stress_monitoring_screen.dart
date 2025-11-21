
import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'package:fl_chart/fl_chart.dart'; 

class StressMonitoringScreen extends StatelessWidget {
  const StressMonitoringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Riwayat Stres',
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Bagian Atas: Tingkat Stres Hari Ini ---
            const Text(
              'Tingkat stres hari ini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '180', // Tingkat Stres Utama
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: kSecondaryBlue,
                      ),
                    ),
                    Text(
                      '00:00 am', // Waktu Pengukuran
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                
                // Placeholder Chart (Line Chart Sederhana)
                Expanded(
                  child: SizedBox(
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8.0, top: 8.0),
                      child: LineChart(
                        _buildLineChartData(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // --- Bagian Tengah: Persentase Stres ---
            const Text(
              'Tingkat Stres',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStressStat('12%', 'Rileks', kRelaxColor),
                _buildStressStat('58%', 'Rendah', kLowStressColor),
                _buildStressStat('28%', 'Sedang', kMediumStressColor),
                _buildStressStat('2%', 'Tinggi', kHighStressColor),
              ],
            ),

            const SizedBox(height: 40),
            
            // --- Bagian Bawah: Monitoring Stres ---
            const Text(
              'Monitoring Stres',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            
            Text(
              'Pemantauan tingkat stres membantu Anda memeriksa tingkat stres Anda. Jika Anda merasa kelelahan akibat stres, Anda perlu mengambil langkah-langkah untuk meredakannya.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
            
            const SizedBox(height: 32),
            
            // Tombol Utama
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Aksi: Lakukan Monitoring
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'LAKUKAN MONITORING',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            
            const SizedBox(height: 100), // Ruang untuk Bottom Nav
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk Stat Persentase
  Widget _buildStressStat(String percentage, String label, Color color) {
    return Column(
      children: [
        Text(
          percentage,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        ),
      ],
    );
  }

  // Data Dummy Line Chart untuk Visual
  LineChartData _buildLineChartData() {
    return LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 10,
      minY: 0,
      maxY: 6,
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 3),
            FlSpot(1, 4),
            FlSpot(2, 2),
            FlSpot(3, 5),
            FlSpot(4, 1),
            FlSpot(5, 4),
            FlSpot(6, 3),
            FlSpot(7, 5),
            FlSpot(8, 2),
            FlSpot(9, 6),
            FlSpot(10, 4),
          ],
          isCurved: true,
          color: kSecondaryBlue,
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
        ),
      ],
    );
  }
}