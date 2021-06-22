
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:moor/moor_web.dart';

import 'application_db_builder.dart';

class WebApplicationDbBuilder implements ApplicationDbBuilder {
  @override
  ApplicationDb build() => ApplicationDb(WebDatabase('db', logStatements: true));
}

ApplicationDbBuilder buildDatabase() => WebApplicationDbBuilder();