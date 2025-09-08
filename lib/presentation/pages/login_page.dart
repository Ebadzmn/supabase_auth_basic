import 'package:cart_project/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
   LoginPage({super.key});
      final emailController =TextEditingController();
    final passwordController =TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: BlocConsumer<AuthBloc , AuthState>(listener: (context , state) {
        if (state is AuthSucess) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Success')));
          Navigator.pushReplacementNamed(context, '/profile');
        } else if (state is AuthError) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      } , builder: (context, state) {
        if (State is AuthLoading) {
          return Center(child: CircularProgressIndicator(),);
        } 
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
            TextField(
              controller: emailController,
            ), 
            TextField(
              controller: passwordController,
            ),
          
            ElevatedButton(onPressed: () {
              context.read<AuthBloc>().add(AuthSignInEvent(email: emailController.text, password: passwordController.text));
            }, child: Text('Submit'))
          ],),
        );
      },),
    );
  }
}