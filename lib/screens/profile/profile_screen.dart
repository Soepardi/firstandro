// lib/screens/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import '../../core/constants.dart'; 
import '../../services/auth_provider.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  


  @override
  Widget build(BuildContext context) {
    // Mengakses data user yang sudah terautentikasi
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user; // UserProfile?

    // Tentukan nilai default jika user belum login
    final String username = user?.name ?? 'Tamu (Belum Login)';
    final String email = user?.email ?? 'Silakan login';
    
    // Jika belum login, tampilkan layar login
    if (!authProvider.isLoggedIn) {
      // Navigasi ke login screen
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      });
      return const Center(child: CircularProgressIndicator()); // Tampilkan loading sementara
    }


    return Scaffold(
      appBar: AppBar( /* ... AppBar ... */ ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Profil
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: Column(
                children: [
                  // ... (Stack untuk CircleAvatar dan Tombol Edit)
                  const SizedBox(height: 12),
                  
                  // MENGGUNAKAN user.name
                  Text(username, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), 
                  // MENGGUNAKAN user.email
                  Text(email, style: const TextStyle(fontSize: 14, color: Colors.grey)),          
                ],
              ),
            ),
            
            const Divider(height: 1, color: kCardGrey),
            
            // Menu Opsi
            _buildOptionTile(icon: Icons.assignment_ind_outlined, title: 'Profil Anak', onTap: () {}),
            _buildOptionTile(icon: Icons.settings_outlined, title: 'Pengaturan', onTap: () {}),
            _buildOptionTile(icon: Icons.help_outline, title: 'Bantuan', onTap: () {}),
            _buildOptionTile(icon: Icons.security_outlined, title: 'Keamanan', onTap: () {}),
            
            // Tombol Logout
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.red, size: 24),
              title: const Text('Logout', style: TextStyle(fontSize: 16, color: Colors.red)),
              onTap: () {
                authProvider.logout();
                // Kembali ke Login Screen setelah logout
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  
  _buildOptionTile({required IconData icon, required String title, required Null Function() onTap}) {}
}