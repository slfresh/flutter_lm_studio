import 'package:shared_preferences/shared_preferences.dart';

class TailscaleServiceDiscovery {
  static const String _prefsKeyPrefix = 'tailscale_service_';

  static final Map<String, String> _defaultServices = {
    'lm-studio': '100.64.1.2',
    'backup-server': '100.64.1.3',
  };

  static Future<Map<String, String>> getServices() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<String, String> services = {};

    // Load saved services
    for (final key in prefs.getKeys()) {
      if (key.startsWith(_prefsKeyPrefix)) {
        final serviceName = key.substring(_prefsKeyPrefix.length);
        final ip = prefs.getString(key);
        if (ip != null) {
          services[serviceName] = ip;
        }
      }
    }

    // If no saved services, use defaults
    if (services.isEmpty) {
      return _defaultServices;
    }

    return services;
  }

  static Future<void> addService(String name, String ip) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_prefsKeyPrefix$name', ip);
  }

  static Future<void> removeService(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_prefsKeyPrefix$name');
  }

  static String getServiceUrl(String serviceName, int port) {
    final ip = _defaultServices[serviceName];
    if (ip == null) throw ArgumentError('Unknown service: $serviceName');
    return 'http://$ip:$port';
  }
}