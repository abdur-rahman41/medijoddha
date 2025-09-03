import 'package:flutter/material.dart';
import 'package:medijoddha/views/auth/widgets/sign_in/sign_in_body.dart';
import 'package:medijoddha/views/auth/widgets/sign_in/sign_in_top.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SignInTop(),
            SignInBody(),
          ],
        ),
      ),
    );
  }
}