import 'package:cart_project/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passWordController = TextEditingController();
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('SignUp Page'),
      ),
      body: Padding(padding: EdgeInsets.all(16) , child: BlocConsumer<AuthBloc , AuthState>(listener: (context,state) {
        if (state is AuthSucess) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('SignUp Success')));
        } else if (state is AuthError) {
          print("AuthError: ${state.message}");
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      } , builder: (context,state) {
        if (state is AuthLoading) {
          return Center(child: CircularProgressIndicator(),);
        } 
        return Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
                        TextField(
              controller: passWordController,
              decoration: InputDecoration(labelText: 'password'),
            ),
                        TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'name'),
            ),
                        TextField(
              controller: addressController,
              decoration: InputDecoration(labelText: 'address'),
            ),
            ElevatedButton(onPressed: () {
              context.read<AuthBloc>().add(AuthSignUpEvent(email: emailController.text, password: passWordController.text, name: nameController.text, address: addressController.text));
            }, child: Text('Submit'))
          ],
        );
      },),),
    );
  }
}