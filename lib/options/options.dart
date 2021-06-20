abstract class IOption<TValue> {
  Future<TValue> get value;
}

abstract class IOptionProvider<TValue> extends IOption<TValue> {}