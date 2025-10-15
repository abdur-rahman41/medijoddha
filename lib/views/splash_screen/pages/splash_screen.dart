
// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/reusable/widgets/app_logo.dart';
import 'package:medijoddha/view_models/app/app_base_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  final _appBaseController = AppBaseController();

  @override
  void initState() {
    _checkLoggedInfo();
    super.initState();
  }

  void _checkLoggedInfo() async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.containsKey('authorization')){
      _appBaseController.fetchRequiredAppInfo(context, false);
    }else{
      Timer(const Duration(seconds: 2), () => GoRouter.of(context).pushNamed(RouteConstants.signIn));
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: AppLogo(fontSize: 35),
      )
    );
  }
}