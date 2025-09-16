import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/home/data/repo/repository/home_rebo_impl.dart';
import 'package:news_app/feature/home/presentation/controller/cubit/home_cubit.dart';
import 'package:news_app/feature/home/presentation/screens/home_screen.dart';

void main() {
  final homeRepo = injectableHomeRepo();

  runApp(
    BlocProvider(
      create: (_) => HomeCubit(homeRepo)..getArticles(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
