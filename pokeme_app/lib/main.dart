import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/config/flavors.dart';
import 'core/themes/app_theme.dart';
import 'firebase_options.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/pages/splash/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Flavor (change to Flavor.prod for release)
  FlavorConfig.initialize(Flavor.dev);
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize Hive Local DB
  await Hive.initFlutter();
  await Hive.openBox('userBox');
  await Hive.openBox('contactsBox');
  await Hive.openBox('activityBox');
  
  runApp(const PokeMeApp());
}

class PokeMeApp extends StatelessWidget {
  const PokeMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
      ],
      child: MaterialApp(
        title: 'PokeMe - Elderly Safety',
        debugShowCheckedModeBanner: FlavorConfig.instance.isDev,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: const SplashPage(),
      ),
    );
  }
}
