import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

abstract class IocModule {
  late final GetIt _container = GetIt.instance;

  @nonVirtual Future<void> registerComponents() {
    return registerInContainer(_container);
  }

  Future<void> registerInContainer(GetIt container);
}