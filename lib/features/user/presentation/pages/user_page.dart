import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clean Arch + Cubit + Dio')),
      body: Center(
        child: BlocBuilder<UserCubit, UserState>(
          builder: (context, state) {
            if (state is UserLoading) {
              return const CircularProgressIndicator();
            } else if (state is UserLoaded) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ID: ${state.user.id}'),
                  Text('Name: ${state.user.name}'),
                  Text('Email: ${state.user.email}'),
                ],
              );
            } else if (state is UserError) {
              return Text('Error: ${state.message}', style: const TextStyle(color: Colors.red));
            }
            return const Text('Press the button to fetch user');
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<UserCubit>().fetchUser(2),
        child: const Icon(Icons.download),
      ),
    );
  }
}
