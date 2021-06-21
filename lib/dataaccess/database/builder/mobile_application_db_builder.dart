
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:moor_flutter/moor_flutter.dart';

import 'application_db_builder.dart';

class MobileApplicationDbBuilder implements ApplicationDbBuilder {

  @override
  ApplicationDb build() => ApplicationDb(FlutterQueryExecutor.inDatabaseFolder(path: 'db.sqlite'));
}

ApplicationDbBuilder buildDatabase() => MobileApplicationDbBuilder();