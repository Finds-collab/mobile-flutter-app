import 'package:cookie_jar/cookie_jar.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @preResolve
  Future<CookieJar> cookieJar() async {
    final tempDir = await getTemporaryDirectory();

    final tempPath = tempDir.path;
    final cookieJar = PersistCookieJar(
      storage: FileStorage(tempPath),
    );
    return cookieJar;
  }
}
