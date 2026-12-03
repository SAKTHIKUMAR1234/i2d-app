/// Configuration for talking to the I2D core service.
class ApiConfig {
  const ApiConfig._();

  /// Base URL of the I2D core API.
  ///
  /// Override at build time with `--dart-define=I2D_API_URL=...`.
  /// The default points at the host machine from an Android emulator.
  static const String baseUrl = String.fromEnvironment(
    'I2D_API_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );
}
