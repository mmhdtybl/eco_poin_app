import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/providers/auth_provider.dart';
import 'package:eco_poin_app/screens/auth/register_screen.dart'; 
import 'package:eco_poin_app/screens/auth/introduction_screen.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk menangkap input teks
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Bagian Logo EcoPoin ---
                Image.asset(
                  'assets/images/4.png', 
                  height: 250, 
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 50),

                // --- Input Username ---
                _buildTextField(
                  controller: _usernameController,
                  hintText: 'Username atau Email',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 15),

                // --- Input Password ---
                _buildTextField(
                  controller: _passwordController,
                  hintText: 'Password',
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),
                const SizedBox(height: 40),

                // --- Tombol Login Utama ---
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: authProvider.isLoading 
                      ? null 
                      : () async {
                          // Menjalankan logika login API DummyJSON
                          bool success = await authProvider.login(
                            _usernameController.text, 
                            _passwordController.text
                          );

                          if (success && mounted) {
                            // Jika berhasil, lanjut ke Introduction (3 Slide)
                            Navigator.pushReplacement(
                              context, 
                              MaterialPageRoute(builder: (_) => const IntroductionScreen())
                            );
                          } else if (mounted) {
                            // Feedback jika login gagal
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Username atau Password salah!'),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    child: authProvider.isLoading
                      ? const SizedBox(
                          height: 25,
                          width: 25,
                          child: CircularProgressIndicator(
                            color: Colors.white, 
                            strokeWidth: 3,
                          ),
                        )
                      : const Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 20, 
                            fontWeight: FontWeight.bold, 
                            color: Colors.white,
                          ),
                        ),
                  ),
                ),
                const SizedBox(height: 15),
                
                // --- Tombol Register ---
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const RegisterScreen()),
                      );
                    }, 
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF2E7D32), width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Register', 
                      style: TextStyle(
                        color: Color(0xFF2E7D32), 
                        fontSize: 18, 
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),
                const Text(
                  'Or Login with', 
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const SizedBox(height: 25),

                // --- Tombol Sosial Media ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton('assets/images/ic_facebook.png'),
                    const SizedBox(width: 25),
                    _socialButton('assets/images/ic_google.png'),
                    const SizedBox(width: 25),
                    _socialButton('assets/images/ic_apple.png'),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget Helper: TextField
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
      ),
    );
  }

  // Widget Helper: Social Media Button
  Widget _socialButton(String assetPath) {
    return Container(
      padding: const EdgeInsets.all(15),
      height: 70, 
      width: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), 
            blurRadius: 10, 
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Image.asset(assetPath, fit: BoxFit.contain),
    );
  }
}