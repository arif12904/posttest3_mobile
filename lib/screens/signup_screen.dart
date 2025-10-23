import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  String gender = "Laki-laki";
  bool agree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/logo-fitzy.png', height: 70),
              const SizedBox(height: 12),
              const Text(
                "Buat Akunmu dan Nikmati Kemudahan Belanja Modern",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Email", style: TextStyle(fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 6),
              const CustomTextField(
                hint: "cth: arifseptian01@gmail.com",
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Username", style: TextStyle(fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 6),
              const CustomTextField(
                hint: "cth: arifsept",
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Password", style: TextStyle(fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 6),
              const CustomTextField(
                hint: "cth: bla1234",
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Konfirmasi Password", style: TextStyle(fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 6),
              const CustomTextField(
                hint: "cth: bla1234",
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Jenis Kelamin", style: TextStyle(fontWeight: FontWeight.w500)),
              ),
              Row(
                children: [
                  Radio(
                    value: "Laki-laki",
                    groupValue: gender,
                    activeColor: Colors.red,
                    onChanged: (value) {
                      setState(() => gender = value.toString());
                    },
                  ),
                  const Text("Laki-laki"),
                  Radio(
                    value: "Perempuan",
                    groupValue: gender,
                    activeColor: Colors.red,
                    onChanged: (value) {
                      setState(() => gender = value.toString());
                    },
                  ),
                  const Text("Perempuan"),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Checkbox(
                    value: agree,
                    activeColor: Colors.red,
                    onChanged: (value) {
                      setState(() => agree = value ?? false);
                    },
                  ),
                  const Expanded(
                    child: Text(
                      "Saya setuju dengan Syarat dan Ketentuan yang berlaku",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Akun berhasil dibuat!"),
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 1),
                    ),
                  );
                  Future.delayed(const Duration(seconds: 1), () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  });
                },
                child: const Text(
                  "Daftar",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Sudah memiliki akun? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                    child: const Text(
                      "Masuk sekarang!",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
