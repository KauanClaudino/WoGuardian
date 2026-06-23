import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient supabase = Supabase.instance.client;

  Future<AuthResponse> cadastrar({
    required String email,
    required String senha,
  }) async {
    return await supabase.auth.signUp(
      email: email,
      password: senha,
    );
  }

  Future<AuthResponse> loginComCpf({
  required String cpf,
  required String senha,
}) async {

  final cpfLimpo = cpf
      .replaceAll('.', '')
      .replaceAll('-', '');

  final usuario = await supabase
      .from('usuarios')
      .select('email')
      .eq('cpf', cpfLimpo)
      .single();

  final email = usuario['email'];

  return await supabase.auth.signInWithPassword(
    email: email,
    password: senha,
  );
}
   Future<void> redefinirSenha(String email) async {
  await supabase.auth.resetPasswordForEmail(
    email,
    redirectTo: 'myapp://reset-password',
  );
}

  Future<void> logout() async {
    await supabase.auth.signOut();
  }

  User? get usuarioAtual => supabase.auth.currentUser;
}