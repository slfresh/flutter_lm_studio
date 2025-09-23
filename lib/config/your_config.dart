class MyDeviceConfig {
  // Your Gaming PC (LM Studio Server)
  static const String GAMING_PC_TAILSCALE_IP = '100.119.104.37';
  static const String GAMING_PC_LOCAL_IP = '192.168.178.24'; // Update with your local IP
  
  // Your Samsung Phone
  static const String PHONE_TAILSCALE_IP = '100.77.255.67';
  
  // LM Studio Configuration
  static const int LM_STUDIO_PORT = 1234;
  static const String DEFAULT_MODEL = 'qwen/qwen3-coder-30b';
  
  // Server URLs
  static const String TAILSCALE_SERVER_URL = 'http://100.119.104.37:1234';
  static const String LOCAL_SERVER_URL = 'http://192.168.178.24:1234'; // Update with local IP
}