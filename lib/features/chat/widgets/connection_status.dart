import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../../../core/network/network_detector.dart';

class ConnectionStatusBar extends StatefulWidget {
  const ConnectionStatusBar({super.key});
  
  @override
  State<ConnectionStatusBar> createState() => _ConnectionStatusBarState();
}

class _ConnectionStatusBarState extends State<ConnectionStatusBar> {
  final NetworkDetector _networkDetector = NetworkDetector();
  NetworkType _networkType = NetworkType.none;
  
  @override
  void initState() {
    super.initState();
    _checkNetwork();
    _networkDetector.onNetworkChange.listen((type) {
      if (mounted) {
        setState(() {
          _networkType = type;
        });
      }
    });
  }
  
  Future<void> _checkNetwork() async {
    final type = await _networkDetector.detectNetworkType();
    if (mounted) {
      setState(() {
        _networkType = type;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Consumer<ChatProvider>(
      builder: (context, provider, _) {
        final isConnected = provider.isConnected;
        final selectedModel = provider.selectedModel;
        
        Color statusColor;
        String statusText;
        IconData statusIcon;
        
        if (isConnected) {
          statusColor = Colors.green;
          statusIcon = Icons.check_circle;
          statusText = selectedModel != null 
              ? 'Connected • $selectedModel' 
              : 'Connected';
        } else if (_networkType == NetworkType.none) {
          statusColor = Colors.orange;
          statusIcon = Icons.wifi_off;
          statusText = 'No network connection';
        } else {
          statusColor = Colors.red;
          statusIcon = Icons.error_outline;
          statusText = 'LM Studio not connected';
        }
        
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          color: statusColor.withOpacity(0.1),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                statusIcon,
                size: 16,
                color: statusColor,
              ),
              const SizedBox(width: 8),
              Text(
                statusText,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                _getNetworkTypeLabel(_networkType),
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                  fontSize: 12,
                ),
              ),
              if (provider.isLoading) ...[
                const SizedBox(width: 8),
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
  
  String _getNetworkTypeLabel(NetworkType type) {
    switch (type) {
      case NetworkType.wifi:
        return 'Wi-Fi';
      case NetworkType.mobile:
        return 'Mobile';
      case NetworkType.vpn:
        return 'Tailscale';
      case NetworkType.none:
        return 'Offline';
    }
  }
}