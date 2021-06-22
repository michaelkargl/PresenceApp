import 'application_db_builder.dart';

/// This class acts as an import stub to switch between different implementatons
/// based on the desired environemnt (web, mobile, desktop)
ApplicationDbBuilder buildDatabase() => throw UnsupportedError('Unable to build a db instance from within a stub.');