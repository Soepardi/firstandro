import 'package:flutter/material.dart';
import '../../widgets/custom_widgets.dart'; 
import 'verify_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}


class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  
  String? _errorMessage;

  @override
  void dispose() {
    // Penting: Bersihkan controllers saat widget dibuang
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegistration() {
    final email = _emailController.text.trim();
    final name = _nameController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // Reset pesan error
    setState(() {
      _errorMessage = null;
    });

    // Validasi sederhana
    if (email.isEmpty || name.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      setState(() {
        _errorMessage = "Semua kolom harus diisi.";
      });
      return;
    }

    if (password != confirmPassword) {
      setState(() {
        _errorMessage = "Kata sandi dan konfirmasi kata sandi tidak cocok.";
      });
      return;
    }

    // --- Logika Registrasi Berhasil ---
    // 
    
   
    Navigator.push(context, MaterialPageRoute(builder: (_) => const VerifyScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Akun", style: TextStyle(fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text("Atau daftar dengan", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(child: SocialButton(label: "Google", icon: Icons.g_mobiledata, color: Colors.red)),
                SizedBox(width: 16),
                Expanded(child: SocialButton(label: "Facebook", icon: Icons.facebook, color: Colors.blue)),
              ],
            ),
            const SizedBox(height: 24),
            const Text("Masukkan data dirimu untuk mendaftar", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            
            
            CustomTextField(label: "Email", controller: _emailController),
            CustomTextField(label: "Buat Nama", controller: _nameController),
            CustomTextField(label: "Buat Kata Sandi", isPassword: true, controller: _passwordController),
            CustomTextField(label: "Konfirm Kata Sandi", isPassword: true, controller: _confirmPasswordController),
            
            
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),

            const SizedBox(height: 8),
            
            PrimaryButton(
              label: "DAFTAR", 
              onPressed: _handleRegistration, 
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}