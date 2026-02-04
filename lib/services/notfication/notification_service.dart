import 'dart:convert';

import 'package:onesignal_flutter/onesignal_flutter.dart';

class NotificationService {
  NotificationService({required Map fullJson}) : _fullJson = fullJson;

  final Map _fullJson;

  /// Safely parsed config
  late final List config = _parseConfig();

  /// OneSignal App ID
  late final String oneSignalId = _fullJson['onesignal-id'] as String? ?? '';

  List _parseConfig() {
    try {
      final versions = _fullJson['versions'] as Map?;
      final raw = versions?['extra_config'];

      if (raw is String && raw.isNotEmpty) {
        return jsonDecode(raw) as List;
      }
    } catch (_) {}

    return const [];
  }

  Future<void> init() async {
    if (oneSignalId.isEmpty) return;
    await OneSignal.Notifications.requestPermission(false);
    OneSignal.initialize(oneSignalId);
  }
}
