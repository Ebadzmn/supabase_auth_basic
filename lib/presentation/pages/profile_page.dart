import 'package:cart_project/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Page'),
      ),
      body: BlocBuilder<AuthBloc , AuthState>(builder: (context , state) {
        if (state is AuthLoading) {
          return Center(child: CircularProgressIndicator(),);
        } else if (state is AuthSucess) {
          final user = state.user;
          return Padding(padding: EdgeInsets.all(16), child: Column(children: [
            Text('Name : ${user.name}')
          ],),);
        } else if (state is AuthError) {
          return Center(child: Text('ERROR : ${state.message}'),);
        } 
        return Center(child: Text('No user log in'),);
      }),
    );
  }
}