import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../widgets/custom_widgets.dart'; 
import '../main_container.dart'; 
import 'register_screen.dart';
import '../../services/auth_service.dart';
import '../../services/auth_provider.dart';
import '../../models/users_model.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _errorMessage;
  

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    final username = _usernameController.text.trim(); 
    final password = _passwordController.text;

    setState(() {
      _errorMessage = null; 
    });

  
    if (username.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = "Nama pengguna dan kata sandi harus diisi.";
      });
      return;
    }

  
    final UserProfile? authenticatedUser = authenticateUser(username, password);

    if (authenticatedUser != null) {
    
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.setUser(authenticatedUser); 


      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Selamat datang, ${authenticatedUser.name}! Role: ${authenticatedUser.role}'),
          duration: const Duration(seconds: 2),
        ),
      );

  
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MainContainer()));
          
    } else {

      setState(() {
        _errorMessage = "Nama pengguna atau kata sandi salah.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text("Masuk",
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: Text("Masuk ke", style: kTitleStyle)),
            const Center(
                child: Text("CalmiBand",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryBlue))),
            const SizedBox(height: 30),
            

            const Center(
                child:
                    Text("Masuk dengan", style: TextStyle(color: Colors.grey))),
            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                    child: SocialButton(
                        label: "Google",
                        icon: Icons.g_mobiledata,
                        color: Colors.red)),
                SizedBox(width: 16),
                Expanded(
                    child: SocialButton(
                        label: "Facebook",
                        icon: Icons.facebook,
                        color: Colors.blue)),
              ],
            ),
            
            const SizedBox(height: 30),
            const Center(
                child: Text("Masukkan data dirimu",
                    style: TextStyle(color: Colors.grey))),
            const SizedBox(height: 16),


            CustomTextField(
              label: "Nama Pengguna",
              controller: _usernameController, 
            ),

            CustomTextField(
              label: "Kata Sandi",
              isPassword: true,
              controller: _passwordController, 
            ),
            

            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Checkbox(value: false, onChanged: (v) {}),
                  const Text("Ingat Akun Saya", style: TextStyle(fontSize: 12))
                ]),
                TextButton(
                    onPressed: () {},
                    child: const Text("Lupa kata sandi?",
                        style: TextStyle(fontSize: 12, color: kPrimaryBlue)))
              ],
            ),
            
            const SizedBox(height: 40), 
            

            PrimaryButton(
              label: "MASUK",
              onPressed: _handleLogin, 
            ),
            

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Belum punya akun? "),
                TextButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterScreen())),
                    child: const Text("Daftar di sini",
                        style: TextStyle(color: kPrimaryBlue)))
              ],
            ),
             const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}