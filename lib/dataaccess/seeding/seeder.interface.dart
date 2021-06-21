abstract class ISeeder<TSeedValue> {
  Future<bool> testSeedAsync();
  Future<void> seedAsync();
}