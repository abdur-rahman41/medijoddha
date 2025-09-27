import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medijoddha/core/routes/routes.dart';
import 'package:medijoddha/data/dependency/init_dependency.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  //await InitDependencyMain.injectDependency();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
    )
  );
  runApp(const Medijoddha());
}

class Medijoddha extends StatelessWidget {
  const Medijoddha({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: InitDependencyMain.providers,
      child: MaterialApp.router(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        ),
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

