import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sample_bloc_project/ui_layer/login_screen.dart';
import 'package:sample_bloc_project/utils/app_bloc_provider.dart';
import 'package:sample_bloc_project/utils/bloc_observer.dart';

void main() {
  Bloc.observer = MyBlocObserver();
  runApp(

    MultiBlocProvider(
      providers: AppBlocProvider.allBlocProviders,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
