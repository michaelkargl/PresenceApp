import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

abstract class IocModule {
  @nonVirtual Future<void> registerComponents() {
    final rootContainer = GetIt.instance;
    return registerInContainer(rootContainer);
  }

  Future<void> registerInContainer(GetIt rootContainer);
}