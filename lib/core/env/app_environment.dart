enum AppEnvironment { dev, uat, prod }

class AppConfig {
  final AppEnvironment env;
  const AppConfig(this.env);

  static late AppConfig instance;

  static void init(AppEnvironment env) {
    instance = AppConfig(env);
  }
}