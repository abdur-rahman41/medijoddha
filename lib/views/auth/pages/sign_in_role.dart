import 'package:flutter/material.dart';
import 'package:medijoddha/views/auth/widgets/sign_in_role/sign_in_role_body.dart';
import 'package:medijoddha/views/auth/widgets/sign_in_role/sign_in_role_top.dart';

class SignInRole extends StatelessWidget {
  const SignInRole({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SignInRoleTop(),
            SignInRoleBody(),
          ],
        ),
      ),
    );
  }
}