import '../application_db.dart';

import 'application_db_builder_stub.dart'
  if(dart.library.io) 'mobile_application_db_builder.dart'
  if(dart.library.js) 'web_application_db_builder.dart';

abstract class ApplicationDbBuilder {

  ApplicationDb build();

  factory ApplicationDbBuilder() => buildDatabase();
}