enum EnvironmentType { dev, staging, prod }

/// Environment configuration for Expense Simplified.
class Env {
  final EnvironmentType environmentType;
  final String appTitle;
  final String baseUrl;
  final bool enableLogging;

  const Env({
    required this.environmentType,
    required this.appTitle,
    required this.baseUrl,
    this.enableLogging = true,
  });

  static Env _current = const Env(
    environmentType: EnvironmentType.dev,
    appTitle: 'Expense Simplified Dev',
    baseUrl: 'http://192.168.43.31:8080', // 10.0.2.2 for Android emulator; change to localhost for Desktop/Web/iOS
    enableLogging: true,
  );

  static Env get current => _current;

  static void init(Env env) {
    _current = env;
  }

  static bool get isDev => _current.environmentType == EnvironmentType.dev;
  static bool get isStaging => _current.environmentType == EnvironmentType.staging;
  static bool get isProd => _current.environmentType == EnvironmentType.prod;
}
