import 'dart:math' as math;

import '../generated/protocol.dart';

class CompatibilityEvaluation {
  const CompatibilityEvaluation({
    required this.verdict,
    required this.score,
    required this.reasons,
  });

  /// One of: 'exact_match', 'potentially_compatible', 'not_compatible'
  final String verdict;

  /// Deterministic 0..100 compatibility percentage computed from real criteria.
  final int score;

  final List<String> reasons;
}

/// Technical electronics compatibility engine.
/// Validates critical electrical and mechanical parameters before scoring:
/// - Voltage mismatches (>5% tolerance) -> ALWAYS `not_compatible`
/// - Polarity mismatches -> ALWAYS `not_compatible`
/// - Under-rated current or wattage -> ALWAYS `not_compatible`
/// - Hard physical standard mismatches (DDR3 vs DDR4, SO-DIMM vs DIMM, fan size,
///   battery chemistry) -> ALWAYS `not_compatible`
/// - Never returns random or hardcoded percentages.
class CompatibilityEngine {
  CompatibilityEngine._();

  static const double _earthRadiusKm = 6371.0;

  static double distanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final dLat = _rad(lat2 - lat1);
    final dLon = _rad(lon2 - lon1);
    final rLat1 = _rad(lat1);
    final rLat2 = _rad(lat2);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(rLat1) *
            math.cos(rLat2) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    return _earthRadiusKm * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  static double _rad(double deg) => deg * math.pi / 180.0;

  static CompatibilityEvaluation evaluate({
    required String targetCategoryKey,
    required Map<String, String> requiredSpecs,
    required ComponentListing candidate,
    required List<ComponentSpec> candidateSpecs,
    double? distanceKm,
  }) {
    final reasons = <String>[];
    final candMap = <String, ComponentSpec>{};
    for (final s in candidateSpecs) {
      candMap[s.specKey] = s;
    }

    // 1. Category check
    if (candidate.categoryKey != targetCategoryKey) {
      return const CompatibilityEvaluation(
        verdict: 'not_compatible',
        score: 0,
        reasons: ['Category mismatch: different electronics category'],
      );
    }

    var hardIncompatible = false;
    var softWarning = false;
    var matchedCriteria = 0;
    var evaluatedCriteria = 0;

    // 2. Electrical Voltage validation (strict ±5% tolerance)
    final reqVoltage = _parseNum(requiredSpecs['outputVoltageV']);
    if (reqVoltage != null && reqVoltage > 0) {
      evaluatedCriteria++;
      final candVoltage = _specNum(candMap['outputVoltageV']);
      if (candVoltage == null) {
        softWarning = true;
        reasons.add('Voltage not specified on listing (${reqVoltage}V required)');
      } else {
        final relDiff = (candVoltage - reqVoltage).abs() / reqVoltage;
        if (relDiff > 0.05) {
          hardIncompatible = true;
          reasons.add(
            'Electrically incompatible: ${candVoltage}V vs ${reqVoltage}V required',
          );
        } else {
          matchedCriteria++;
          reasons.add('Voltage exact match (${candVoltage}V)');
        }
      }
    }

    // 3. Polarity validation (strict)
    final reqPolarity = _norm(requiredSpecs['polarity']);
    if (reqPolarity.isNotEmpty) {
      evaluatedCriteria++;
      final candPolarity = _norm(candMap['polarity']?.specValue);
      if (candPolarity.isEmpty) {
        softWarning = true;
        reasons.add('Verify polarity before use ($reqPolarity required)');
      } else if (candPolarity != reqPolarity) {
        hardIncompatible = true;
        reasons.add(
          'Polarity mismatch: ${candMap['polarity']!.specValue} vs ${requiredSpecs['polarity']}',
        );
      } else {
        matchedCriteria++;
        reasons.add('Polarity verified (${candMap['polarity']!.specValue})');
      }
    }

    // 4. Current capacity (supply must meet or exceed required current)
    final reqCurrent = _parseNum(requiredSpecs['outputCurrentA']);
    if (reqCurrent != null && reqCurrent > 0) {
      evaluatedCriteria++;
      final candCurrent = _specNum(candMap['outputCurrentA']);
      if (candCurrent == null) {
        softWarning = true;
        reasons.add('Current rating not specified (${reqCurrent}A required)');
      } else if (candCurrent < reqCurrent * 0.98) {
        hardIncompatible = true;
        reasons.add(
          'Insufficient current: ${candCurrent}A supplied vs ${reqCurrent}A required',
        );
      } else {
        matchedCriteria++;
        final note = candCurrent > reqCurrent * 1.05
            ? 'Current safe headroom (${candCurrent}A ≥ ${reqCurrent}A)'
            : 'Current exact match (${candCurrent}A)';
        reasons.add(note);
      }
    }

    // 5. Wattage (supply must meet or exceed required wattage)
    final reqWatt = _parseNum(requiredSpecs['wattageW']);
    if (reqWatt != null && reqWatt > 0) {
      evaluatedCriteria++;
      final candWatt = _specNum(candMap['wattageW']);
      if (candWatt == null) {
        softWarning = true;
        reasons.add('Wattage not specified (${reqWatt}W required)');
      } else if (candWatt < reqWatt * 0.95) {
        hardIncompatible = true;
        reasons.add(
          'Under-powered: ${candWatt}W vs ${reqWatt}W required',
        );
      } else {
        matchedCriteria++;
        reasons.add('Wattage compatible (${candWatt}W ≥ ${reqWatt}W)');
      }
    }

    // 6. Strict generation/chemistry/form-factor/size keys
    const strictExactKeys = {
      'ddrGeneration': 'DDR Generation',
      'chemistry': 'Battery Chemistry',
      'formFactor': 'Form Factor',
      'acDcType': 'AC/DC Type',
    };
    for (final entry in strictExactKeys.entries) {
      final reqVal = _norm(requiredSpecs[entry.key]);
      if (reqVal.isEmpty) continue;
      evaluatedCriteria++;
      final candSpec = candMap[entry.key];
      final candVal = _norm(candSpec?.specValue);
      if (candVal.isEmpty) {
        softWarning = true;
        reasons.add('${entry.value} unspecified on listing');
      } else if (candVal != reqVal &&
          !candVal.contains(reqVal) &&
          !reqVal.contains(candVal)) {
        hardIncompatible = true;
        reasons.add(
          '${entry.value} mismatch: ${candSpec!.specValue} vs ${requiredSpecs[entry.key]}',
        );
      } else {
        matchedCriteria++;
        reasons.add('${entry.value} matches (${candSpec!.specValue})');
      }
    }

    // 7. Fan size (strict physical fit)
    final reqFan = _parseNum(requiredSpecs['fanSizeMm']);
    if (reqFan != null && reqFan > 0) {
      evaluatedCriteria++;
      final candFan = _specNum(candMap['fanSizeMm']);
      if (candFan == null) {
        softWarning = true;
        reasons.add('Fan size not listed (${reqFan.round()}mm required)');
      } else if ((candFan - reqFan).abs() > 1.0) {
        hardIncompatible = true;
        reasons.add(
          'Fan size mismatch: ${candFan.round()}mm vs ${reqFan.round()}mm required',
        );
      } else {
        matchedCriteria++;
        reasons.add('Fan mounting size matches (${candFan.round()}mm)');
      }
    }

    // 8. Connector type (exact match vs potentially adaptable)
    final reqConn = _norm(requiredSpecs['connectorType']);
    if (reqConn.isNotEmpty) {
      evaluatedCriteria++;
      final candConn = _norm(candMap['connectorType']?.specValue);
      if (candConn.isEmpty) {
        softWarning = true;
        reasons.add('Connector type not specified');
      } else if (candConn == reqConn ||
          candConn.contains(reqConn) ||
          reqConn.contains(candConn)) {
        matchedCriteria++;
        reasons.add('Connector matches (${candMap['connectorType']!.specValue})');
      } else {
        // Different connector on display/charger/cooling is never an exact match
        if (targetCategoryKey == 'displays_peripherals' ||
            targetCategoryKey == 'cables_connectors') {
          hardIncompatible = true;
          reasons.add(
            'Connector incompatible: ${candMap['connectorType']!.specValue} vs ${requiredSpecs['connectorType']}',
          );
        } else {
          softWarning = true;
          reasons.add(
            'Different connector (${candMap['connectorType']!.specValue}) — adapter may be required',
          );
        }
      }
    }

    // 9. Minimum capacity / frequency / screen size checks
    const minNumericKeys = {
      'capacityGb': ('Capacity', 'GB'),
      'capacityMah': ('Capacity', 'mAh'),
      'frequencyMhz': ('Frequency', 'MHz'),
    };
    for (final entry in minNumericKeys.entries) {
      final reqVal = _parseNum(requiredSpecs[entry.key]);
      if (reqVal == null || reqVal <= 0) continue;
      evaluatedCriteria++;
      final candVal = _specNum(candMap[entry.key]);
      if (candVal == null) {
        softWarning = true;
        reasons.add('${entry.value.$1} not listed');
      } else if (candVal < reqVal * 0.95) {
        softWarning = true;
        reasons.add(
          'Lower ${entry.value.$1.toLowerCase()}: ${candVal.round()} ${entry.value.$2} vs ${reqVal.round()} ${entry.value.$2}',
        );
      } else {
        matchedCriteria++;
        reasons.add(
          '${entry.value.$1} meets spec (${candVal.round()} ${entry.value.$2})',
        );
      }
    }

    // 10. Screen size / resolution / other soft text specs
    const softTextKeys = {
      'resolution': 'Resolution',
      'standard': 'Standard',
      'mcuChipset': 'Chipset',
      'protocol': 'Protocol',
      'compatibility': 'Compatibility',
      'screenSizeInch': 'Screen Size',
    };
    for (final entry in softTextKeys.entries) {
      final reqVal = _norm(requiredSpecs[entry.key]);
      if (reqVal.isEmpty) continue;
      evaluatedCriteria++;
      final candSpec = candMap[entry.key];
      final candVal = _norm(candSpec?.specValue);
      if (candVal.isEmpty) {
        softWarning = true;
      } else if (candVal == reqVal ||
          candVal.contains(reqVal) ||
          reqVal.contains(candVal)) {
        matchedCriteria++;
        reasons.add('${entry.value} matches (${candSpec!.specValue})');
      } else {
        softWarning = true;
        reasons.add(
          '${entry.value} differs (${candSpec!.specValue} vs ${requiredSpecs[entry.key]})',
        );
      }
    }

    // Compute real weighted score (Specs 65%, Condition 15%, Proximity 20%)
    double specScore;
    if (evaluatedCriteria == 0) {
      // Category matches with structured specs available
      specScore = candidateSpecs.isNotEmpty ? 48.0 : 35.0;
      reasons.add('Same electronics category');
    } else {
      specScore = (matchedCriteria / evaluatedCriteria) * 65.0;
    }

    final conditionScore = switch (candidate.condition) {
      'like_new' => 15.0,
      'good_working' => 13.0,
      'untested' => 7.0,
      'for_parts' => 5.0,
      _ => 8.0,
    };

    double distanceScore = 10.0;
    if (distanceKm != null) {
      if (distanceKm <= 2.0) {
        distanceScore = 20.0;
        reasons.add('Very close (${distanceKm.toStringAsFixed(1)} km)');
      } else if (distanceKm <= 5.0) {
        distanceScore = 16.0;
        reasons.add('Nearby (${distanceKm.toStringAsFixed(1)} km)');
      } else if (distanceKm <= 12.0) {
        distanceScore = 11.0;
      } else {
        distanceScore = 5.0;
      }
    }

    if (hardIncompatible) {
      // Hard electrical or physical incompatibility caps score <= 35%
      final capped = (specScore * 0.35 + distanceScore * 0.4).round().clamp(5, 35);
      return CompatibilityEvaluation(
        verdict: 'not_compatible',
        score: capped,
        reasons: reasons,
      );
    }

    final totalScore = (specScore + conditionScore + distanceScore).round().clamp(10, 100);

    if (!softWarning && evaluatedCriteria > 0 && matchedCriteria == evaluatedCriteria) {
      return CompatibilityEvaluation(
        verdict: 'exact_match',
        score: totalScore,
        reasons: reasons,
      );
    }

    if (!softWarning && evaluatedCriteria == 0 && totalScore >= 72) {
      return CompatibilityEvaluation(
        verdict: 'potentially_compatible',
        score: totalScore,
        reasons: reasons,
      );
    }

    return CompatibilityEvaluation(
      verdict: (!softWarning && totalScore >= 80)
          ? 'exact_match'
          : 'potentially_compatible',
      score: softWarning ? math.min(totalScore, 84) : totalScore,
      reasons: reasons,
    );
  }

  static double? _specNum(ComponentSpec? spec) {
    if (spec == null) return null;
    return spec.numericValue ?? _parseNum(spec.specValue);
  }

  static double? _parseNum(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final match = RegExp(r'(\d+(?:\.\d+)?)').firstMatch(raw);
    if (match == null) return null;
    return double.tryParse(match.group(1)!);
  }

  static String _norm(String? raw) => (raw ?? '').trim().toLowerCase();
}
