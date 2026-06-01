import 'dart:async';
import 'package:flutter/material.dart';
import '../network/network_info.dart';

class ConnectivityProvider extends ChangeNotifier {
  final NetworkInfo _networkInfo;
  StreamSubscription<bool>? _subscription;

  bool _isConnected = true;
  bool get isConnected => _isConnected;

  ConnectivityProvider(this._networkInfo) {
    _init();
  }

  Future<void> _init() async {
    _isConnected = await _networkInfo.isConnected;
    notifyListeners();

    _subscription = _networkInfo.onConnectivityChanged.listen((status) {
      _isConnected = status;
      notifyListeners();
    });
  }

  Future<void> retryConnection() async {
    _isConnected = await _networkInfo.isConnected;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
