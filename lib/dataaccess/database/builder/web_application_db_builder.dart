
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:moor/moor_web.dart';

import 'application_db_builder.dart';

class WebApplicationDbBuilder implements ApplicationDbBuilder {
  @override
  ApplicationDb build() {
    const databaseName = 'db';
    const showLogStatements = true;

    // TODO: https://gitlab.com/ohsnaparts/osasoftworks/zube/zube-mobile/-/issues/48
    // final storage = await MoorWebStorage.indexedDbIfSupported(databaseName);
    // final database  = WebDatabase.withStorage(storage, logStatements: showLogStatements)

    return ApplicationDb(WebDatabase(databaseName, logStatements: showLogStatements));
  }
}

ApplicationDbBuilder buildDatabase() => WebApplicationDbBuilder();