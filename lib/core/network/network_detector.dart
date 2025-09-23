import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:io';

enum NetworkType { wifi, mobile, vpn, none }

class NetworkDetector {
  final Connectivity _connectivity = Connectivity();

  Future<NetworkType> detectNetworkType() async {
    final results = await _connectivity.checkConnectivity();

    if (results.contains(ConnectivityResult.vpn)) return NetworkType.vpn;
    if (results.contains(ConnectivityResult.wifi)) return NetworkType.wifi;
    if (results.contains(ConnectivityResult.mobile)) return NetworkType.mobile;
    return NetworkType.none;
  }

  Future<String?> getWifiIP() async {
    try {
      final interfaces = await NetworkInterface.list(
        includeLoopback: false,
        type: InternetAddressType.IPv4,
      );
      for (final iface in interfaces) {
        for (final addr in iface.addresses) {
          final ip = addr.address;
          if (ip.startsWith('192.168.') || ip.startsWith('10.') ||
              ip.startsWith('172.16.') || ip.startsWith('172.17.') ||
              ip.startsWith('172.18.') || ip.startsWith('172.19.') ||
              ip.startsWith('172.20.') || ip.startsWith('172.21.') ||
              ip.startsWith('172.22.') || ip.startsWith('172.23.') ||
              ip.startsWith('172.24.') || ip.startsWith('172.25.') ||
              ip.startsWith('172.26.') || ip.startsWith('172.27.') ||
              ip.startsWith('172.28.') || ip.startsWith('172.29.') ||
              ip.startsWith('172.30.') || ip.startsWith('172.31.')) {
            return ip;
          }
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Stream<NetworkType> get onNetworkChange {
    return _connectivity.onConnectivityChanged.map((results) {
      if (results.contains(ConnectivityResult.vpn)) return NetworkType.vpn;
      if (results.contains(ConnectivityResult.wifi)) return NetworkType.wifi;
      if (results.contains(ConnectivityResult.mobile)) return NetworkType.mobile;
      return NetworkType.none;
    });
  }
}