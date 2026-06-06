import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../service/authusers.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;

  final AuthUserService authService =
  AuthUserService();

  login() async {

    setState(() {
      loading = true;
    });

    bool success = await authService.login(
      email: emailController.text,
      password: passwordController.text,
    );

    setState(() {
      loading = false;
    });

    if (success) {

      context.go('/home');

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Email ou mot de passe incorrect"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Login"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: loading ? null : login,
              child: loading
                  ? CircularProgressIndicator()
                  : Text("Login"),
            ),

            TextButton(
              onPressed: () {
                context.go('/register');
              },
              child: Text("Créer un compte"),
            )
          ],
        ),
      ),
    );
  }
}