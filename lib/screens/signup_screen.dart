import 'package:expense_tracker/screens/home_screen.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();

}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService authService = AuthService();

  Future<void> signupUser() async {
    final result = await authService.signup(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );
    ScaffoldMessenger.of(context,).showSnackBar(
      SnackBar(
        content: Text(result['message'],),
      ),
    );
    Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => HomeScreen(),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Signup', style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),SizedBox(height: 30),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () async {
                  await signupUser();
                },
                child: Text('Signup'),
              ),
            ),
          ],

        ),

      ),

    );
  }
}
