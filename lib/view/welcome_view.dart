import 'package:flutter/material.dart';
import 'login_view.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB2EBF2), Color(0xFFE0F7FA), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Icon(Icons.healing, size: 80, color: Colors.teal.shade700),
                      const SizedBox(height: 12),
                      const Text(
                        "MediCall",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF134E5E)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text("Care that flows to you.", style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF134E5E),
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginView()));
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Get Started ", style: TextStyle(fontSize: 18, color: Colors.white)),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text("Already have an account? Log In", style: TextStyle(color: Colors.blueGrey)),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}