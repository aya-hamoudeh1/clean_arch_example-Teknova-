import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart';
import 'features/user/presentation/cubit/user_cubit.dart';
import 'features/user/presentation/pages/user_page.dart';

void main() {
  // Initialize Injectable
  configureDependencies();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clean Arch + Injectable',
      home: BlocProvider(
        create: (context) => getIt<UserCubit>(),
        child: const UserPage(),
      ),
    );
  }
}
