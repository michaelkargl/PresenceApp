import 'package:hello_mqtt/options/options.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPreferenceOptionProvider<TValue> implements IOptionProvider<TValue> {
  late final Future<SharedPreferences> _sharedPreferences;

  Future<SharedPreferences> get sharedPreferences => _sharedPreferences;

  SharedPreferenceOptionProvider(this._sharedPreferences);

  Future<String?> getString(String key) async => await sharedPreferences.then((p) => p.getString(key));
  Future<double?> getDouble(String key) async => await sharedPreferences.then((p) => p.getDouble(key));
}