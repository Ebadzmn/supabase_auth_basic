import 'package:cart_project/data/models/user/user_profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDatasource {
  Future<UserProfileModel> signUp(UserProfileModel model);
  Future<UserProfileModel> signIn (String email , String password);
  Future<UserProfileModel> getProfile(String userId);
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final SupabaseClient client;

  AuthRemoteDatasourceImpl(this.client);

  @override
  Future<UserProfileModel> signUp(UserProfileModel model) async {
    try {
      final res = await client.auth.signUp(
        email: model.email,
        password: model.password,
      );

      final user = res.user;
      if (user == null) {
        throw Exception('SignUp Failed: user is null');
      }

      // Insert into profiles table
      final insertRes = await client.from('profiles').insert({
        'id': user.id,
        'email': model.email,
        'name': model.name,
        'address': model.address,
      });

      print("Insert Result: $insertRes"); // debug

      return UserProfileModel(
        id: user.id,
        email: model.email,
        password: '',
        name: model.name,
        address: model.address,
      );
    } catch (e) {
      print("Signup Error: $e");
      throw Exception('SignUp Failed: $e');
    }
  }
  
  @override
  Future<UserProfileModel> signIn(String email, String password) async{
    final res = await client.auth.signInWithPassword(email: email,password: password);
    final user = res.user;
    if (user == null) throw Exception('Login Failed');
    return getProfile (user.id);
  }
  
  @override
  Future<UserProfileModel> getProfile(String userId) async {
    final res = await client .from('profiles').select().eq('id', userId).single();
    return UserProfileModel(id: res['id'], email: res['email'], password: '', name: res['name'], address: res['address']);
  }



}
