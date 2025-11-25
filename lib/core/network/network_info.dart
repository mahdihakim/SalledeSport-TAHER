import 'package:connectivity_plus/connectivity_plus.dart';

/// Check if device has internet connection
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    // Check if any connection type is available (not none)
    return result.any((connection) => connection != ConnectivityResult.none);
  }
}
