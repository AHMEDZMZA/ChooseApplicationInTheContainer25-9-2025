import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'choose_pages_screen.dart';
import 'manager/coins_app_cubit/coins_cubit.dart';
import 'manager/new_app_cubit/news_cubit.dart';
import 'manager/product_cubit/product_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => NewsCubit()..getArticle(value: 'General'),
        ),
        BlocProvider(create: (context) => CoinsCubit()..getCoins()),
        BlocProvider(create: (context) => ProductCubit()..getProduct()),
      ],
      child: MaterialApp(
        home: ChoosePagesScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
