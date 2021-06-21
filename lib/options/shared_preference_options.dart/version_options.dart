import 'package:shared_preferences/shared_preferences.dart';
import 'shared_preference_options.dart';

class VersionOption {
  double? version;
}

class VersionOptionProvider extends SharedPreferenceOptionProvider<VersionOption>{
  
  VersionOptionProvider(Future<SharedPreferences> _sharedPreferences) : super(_sharedPreferences);

  @override
  Future<VersionOption> get value async => VersionOption()..version = (await getDouble('version'));
}

