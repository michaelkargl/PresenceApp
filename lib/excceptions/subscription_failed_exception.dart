class SubscriptionFailedException implements Exception {
  final String message;

  const SubscriptionFailedException(this.message);
}