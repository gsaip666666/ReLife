import 'package:flutter_test/flutter_test.dart';
import 'package:relife/core/utils/formatters.dart';
import 'package:relife/domain/models/electronics_specs.dart';

void main() {
  group('Electronics-Only Category System', () {
    test('contains strictly the 10 approved electronics categories', () {
      expect(ElectronicsCategoryType.values.length, 10);
      final labels =
          ElectronicsCategoryType.values.map((c) => c.label.toLowerCase());
      for (final banned in ['wood', 'textile', 'fabric', 'raw material', 'robotics']) {
        expect(labels.any((l) => l.contains(banned)), isFalse);
      }
    });

    test('provides dynamic structured spec fields for every category', () {
      for (final category in ElectronicsCategoryType.values) {
        final fields = ElectronicsSpecSchema.fieldsFor(category);
        expect(fields, isNotEmpty, reason: '${category.label} needs specs');
      }

      final chargerKeys = ElectronicsSpecSchema.fieldsFor(
        ElectronicsCategoryType.chargersAdapters,
      ).map((f) => f.key);
      expect(chargerKeys, containsAll(['outputVoltageV', 'outputCurrentA', 'wattageW', 'connectorType', 'polarity']));

      final ramKeys = ElectronicsSpecSchema.fieldsFor(
        ElectronicsCategoryType.memoryStorage,
      ).map((f) => f.key);
      expect(ramKeys, containsAll(['ddrGeneration', 'capacityGb', 'frequencyMhz']));
    });
  });

  group('INR Pricing Formatters', () {
    test('formats Free, Fixed INR, and Negotiable INR cleanly', () {
      expect(
        Formatters.priceInr(pricingType: 'free', priceInr: 0),
        'Free',
      );
      expect(
        Formatters.priceInr(pricingType: 'fixed', priceInr: 950),
        '₹950',
      );
      expect(
        Formatters.priceInr(pricingType: 'negotiable', priceInr: 12500),
        '₹12,500 (Negotiable)',
      );
    });
  });
}
