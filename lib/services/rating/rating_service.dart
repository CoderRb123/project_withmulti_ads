import 'dart:async';
import 'dart:convert';

import 'package:in_app_review/in_app_review.dart';

class RatingService {
  RatingService({required Map fullJson}) : _fullJson = fullJson;

  final Map _fullJson;

  Timer? _rateTimer;
  bool _hasRequestedReview = false;

  late final List<dynamic> _extraConfig = _parseExtraConfig();

  int get _ratingDurationSeconds {
    try {
      final value = _extraConfig.elementAtOrNull(4)?['ratingDuration'];

      if (value is String || value is int) {
        return int.parse(value.toString());
      }
    } catch (_) {}

    // sensible default (e.g. 5 minutes)
    return 300;
  }

  List<dynamic> _parseExtraConfig() {
    try {
      final versions = _fullJson['versions'] as Map?;
      final raw = versions?['extra_config'];

      if (raw is String && raw.isNotEmpty) {
        return jsonDecode(raw) as List<dynamic>;
      }
    } catch (_) {}

    return const [];
  }

  void init() {
    if (_rateTimer != null || _hasRequestedReview) return;

    _rateTimer = Timer.periodic(
      Duration(seconds: _ratingDurationSeconds),
      (_) => _requestReviewOnce(),
    );
  }

  Future<void> _requestReviewOnce() async {
    if (_hasRequestedReview) return;

    final inAppReview = InAppReview.instance;

    if (await inAppReview.isAvailable()) {
      _hasRequestedReview = true;
      await inAppReview.requestReview();
      dispose(); // stop timer after success
    }
  }

  void dispose() {
    _rateTimer?.cancel();
    _rateTimer = null;
  }
}
