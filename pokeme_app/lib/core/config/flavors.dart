enum Flavor { dev, staging, prod }

class FlavorConfig {
  final Flavor flavor;
  final String baseUrl;
  final bool enableLogging;

  FlavorConfig._({
    required this.flavor,
    required this.baseUrl,
    required this.enableLogging,
  });

  static FlavorConfig? _instance;

  static FlavorConfig get instance => _instance!;

  static void initialize(Flavor flavor) {
    switch (flavor) {
      case Flavor.dev:
        _instance = FlavorConfig._(
          flavor: flavor,
          baseUrl: 'https://dev-api.pokeme.app',
          enableLogging: true,
        );
        break;
      case Flavor.staging:
        _instance = FlavorConfig._(
          flavor: flavor,
          baseUrl: 'https://staging-api.pokeme.app',
          enableLogging: true,
        );
        break;
      case Flavor.prod:
        _instance = FlavorConfig._(
          flavor: flavor,
          baseUrl: 'https://api.pokeme.app',
          enableLogging: false,
        );
        break;
    }
  }

  bool get isDev => flavor == Flavor.dev;
  bool get isStaging => flavor == Flavor.staging;
  bool get isProd => flavor == Flavor.prod;
}
