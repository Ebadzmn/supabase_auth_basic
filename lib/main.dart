import 'package:cart_project/core/di/injection.dart';
import 'package:cart_project/presentation/bloc/auth_bloc.dart';
import 'package:cart_project/presentation/item/item_bloc.dart';
import 'package:cart_project/presentation/pages/item_pages.dart';
import 'package:cart_project/presentation/pages/login_page.dart';
import 'package:cart_project/presentation/pages/profile_page.dart';
import 'package:cart_project/presentation/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://mmosajlnrutqoiapyqzg.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1tb3NhamxucnV0cW9pYXB5cXpnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcxNzk4MTQsImV4cCI6MjA3Mjc1NTgxNH0.Kczdc3Xppw-yTQvZ0sXQB4cxh-PLVDhkLDXp6j9G2qo'
  );
  await initDepandencies();
  final supabase = Supabase.instance.client;
  final session = supabase.auth.currentSession;
  // final startRoute = session != null ? '/profile' : '/login';


  runApp(MyApp(session : session));
}

class MyApp extends StatelessWidget {
  final Session? session;
  const MyApp({super.key, this.session,});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider<ItemBloc>(create: (_) => getIt<ItemBloc>()..add(LoadItemsEvent())),
     BlocProvider<AuthBloc>(create: (_) {
      final bloc = getIt<AuthBloc>();
               if (session != null && session!.user != null) {
              bloc.add(AuthLoadProfileEvent(session!.user.id));
            }
            return bloc;
     })
    ], child: MaterialApp(
      routes: {
        '/login': (_) => LoginPage(),
        '/profile': (_) => ProfilePage()
      },
       home: session != null ? const ProfilePage() : LoginPage(),
    ));
  }
}

