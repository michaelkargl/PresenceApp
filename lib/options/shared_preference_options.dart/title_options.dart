import 'package:shared_preferences/shared_preferences.dart';
import 'shared_preference_options.dart';

class TitleOption {
  String? title;
}

class TitleOptionProvider extends SharedPreferenceOptionProvider<TitleOption> {
  
  TitleOptionProvider(Future<SharedPreferences> _sharedPreferences) : super(_sharedPreferences);

  @override
  Future<TitleOption> get value async => TitleOption()..title = (await getString('app_title'));
}


