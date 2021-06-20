
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/options/options.dart';

extension OptionRegistration on GetIt {
  registerOption<TValue>(IOptionProvider<TValue> options) {
    registerFactory<IOption<TValue>>(() => options);
  }
}

