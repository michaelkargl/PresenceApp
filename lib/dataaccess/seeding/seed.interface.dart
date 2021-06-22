abstract class ISeed<TSeedValue> {
  String get key;
  double get version;
  TSeedValue get value;
}