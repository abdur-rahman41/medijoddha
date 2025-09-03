import 'package:flutter/material.dart';
import 'package:medijoddha/views/auth/widgets/sign_up/sign_up_body.dart';
import 'package:medijoddha/views/auth/widgets/sign_up/sign_up_top.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SignUpTop(),
            SignUpBody(),
          ],
        ),
      ),
    );
  }
}