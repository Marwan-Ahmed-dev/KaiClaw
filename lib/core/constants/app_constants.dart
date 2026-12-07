class AppConstants {
  /// Webhook endpoint supplied at build time via
  /// `--dart-define=KAIOWA_WEBHOOK_URL=...`.
  ///
  /// A webhook URL was previously hardcoded in this repository and exposed in
  /// git history; anyone who had access to that value must rotate the endpoint.
  static const String webhookUrl = String.fromEnvironment('KAIOWA_WEBHOOK_URL');

  static bool get isWebhookConfigured => webhookUrl.trim().isNotEmpty;
}