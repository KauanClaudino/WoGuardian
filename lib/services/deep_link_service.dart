import 'package:app_links/app_links.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../main.dart'; // importa o navigatorKey

class DeepLinkService {
  final _appLinks = AppLinks();

  void iniciar() {
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) _processarLink(uri);
    });

    _appLinks.uriLinkStream.listen((uri) {
      _processarLink(uri);
    });
  }

  Future<void> _processarLink(Uri uri) async {
    final fragment = uri.fragment;

    if (fragment.isNotEmpty) {
      final params = Uri.splitQueryString(fragment);
      final accessToken = params['access_token'];
      final refreshToken = params['refresh_token'];
      final type = params['type'];

      if (type == 'recovery' && accessToken != null && refreshToken != null) {
      
        await Supabase.instance.client.auth.setSession(refreshToken!);
        
        
        navigatorKey.currentState?.pushNamed('/reset-password');
      }
    }
  }
}