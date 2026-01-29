import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquidcoffee/core/theme/app_theme.dart';
import 'package:liquidcoffee/features/home/data/datasources/coffee_service.dart';
import 'package:liquidcoffee/features/home/data/repo/home_repo.dart';
import 'package:liquidcoffee/features/home/presentation/manager/home_cubit.dart';
import 'package:liquidcoffee/features/favorites/presentation/manager/favorites_cubit.dart';
import 'package:liquidcoffee/features/cart/presentation/manager/cart_cubit.dart';

import 'package:liquidcoffee/features/main_layout/presentation/pages/main_layout_page.dart';

void main() {
  HttpOverrides.global = MyHttpOverrides();
  runApp(const LiquidCoffeeApp());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class LiquidCoffeeApp extends StatelessWidget {
  const LiquidCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              HomeCubit(HomeRepo(CoffeeService()))..fetchCoffees(),
        ),

        BlocProvider(create: (context) => FavoritesCubit()),

        BlocProvider(create: (context) => CartCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Liquid Coffee',
        theme: AppTheme.darkTheme,
        home: const MainLayoutPage(),
      ),
    );
  }
}
