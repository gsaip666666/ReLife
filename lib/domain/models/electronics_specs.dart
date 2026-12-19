import 'package:flutter/material.dart';

/// Strict electronics-only categories (10 categories).
/// No unrelated categories (textiles, wood, construction, raw materials,
/// mechanical, unrelated tools/robotics) exist anywhere in RELIFE.
enum ElectronicsCategoryType {
  memoryStorage(
    key: 'memory_storage',
    label: 'Memory and Storage',
    shortLabel: 'Memory & Storage',
    icon: Icons.memory_rounded,
    accentColor: Color(0xFF0B6B7C),
  ),
  chargersAdapters(
    key: 'chargers_adapters',
    label: 'Chargers and Adapters',
    shortLabel: 'Chargers',
    icon: Icons.power_rounded,
    accentColor: Color(0xFF0E7C90),
  ),
  powerSupplies(
    key: 'power_supplies',
    label: 'Power Supplies',
    shortLabel: 'Power Supplies',
    icon: Icons.electrical_services_rounded,
    accentColor: Color(0xFF145C78),
  ),
  batteries(
    key: 'batteries',
    label: 'Batteries',
    shortLabel: 'Batteries',
    icon: Icons.battery_charging_full_rounded,
    accentColor: Color(0xFF0D7A68),
  ),
  coolingComponents(
    key: 'cooling_components',
    label: 'Cooling Components',
    shortLabel: 'Cooling',
    icon: Icons.toys_rounded,
    accentColor: Color(0xFF1589A1),
  ),
  circuitBoards(
    key: 'circuit_boards',
    label: 'Circuit Boards and Controllers',
    shortLabel: 'Circuit Boards',
    icon: Icons.developer_board_rounded,
    accentColor: Color(0xFF0F4C64),
  ),
  cablesConnectors(
    key: 'cables_connectors',
    label: 'Cables and Connectors',
    shortLabel: 'Cables',
    icon: Icons.cable_rounded,
    accentColor: Color(0xFF1B7B8C),
  ),
  displaysPeripherals(
    key: 'displays_peripherals',
    label: 'Displays and Peripherals',
    shortLabel: 'Displays',
    icon: Icons.monitor_rounded,
    accentColor: Color(0xFF125E75),
  ),
  sensorsModules(
    key: 'sensors_modules',
    label: 'Sensors and Electronic Modules',
    shortLabel: 'Sensors',
    icon: Icons.sensors_rounded,
    accentColor: Color(0xFF0E8091),
  ),
  otherElectronics(
    key: 'other_electronics',
    label: 'Other Electronic Components',
    shortLabel: 'Other',
    icon: Icons.precision_manufacturing_outlined,
    accentColor: Color(0xFF3E6170),
  );

  const ElectronicsCategoryType({
    required this.key,
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.accentColor,
  });

  final String key;
  final String label;
  final String shortLabel;
  final IconData icon;
  final Color accentColor;

  static ElectronicsCategoryType fromKey(String? key) {
    return ElectronicsCategoryType.values.firstWhere(
      (c) => c.key == key,
      orElse: () => ElectronicsCategoryType.otherElectronics,
    );
  }
}

class CategorySpecField {
  const CategorySpecField({
    required this.key,
    required this.label,
    this.unit,
    this.hint,
    this.isNumeric = false,
    this.options = const [],
  });

  final String key;
  final String label;
  final String? unit;
  final String? hint;
  final bool isNumeric;
  final List<String> options;
}

/// Dynamic category-specific technical specification definitions.
/// Drives both Post/Scan forms and Discover category-specific filters.
class ElectronicsSpecSchema {
  ElectronicsSpecSchema._();

  static List<CategorySpecField> fieldsFor(ElectronicsCategoryType category) {
    return switch (category) {
      ElectronicsCategoryType.memoryStorage => const [
          CategorySpecField(
            key: 'ddrGeneration',
            label: 'DDR Generation',
            options: ['DDR3', 'DDR4', 'DDR5', 'LPDDR4', 'NVMe', 'SATA'],
          ),
          CategorySpecField(
            key: 'capacityGb',
            label: 'Capacity',
            unit: 'GB',
            hint: 'e.g. 8, 16, 256',
            isNumeric: true,
            options: ['4', '8', '16', '32', '256', '512'],
          ),
          CategorySpecField(
            key: 'frequencyMhz',
            label: 'Frequency',
            unit: 'MHz',
            hint: 'e.g. 2400, 3200',
            isNumeric: true,
            options: ['1600', '2400', '2666', '3200', '4800'],
          ),
          CategorySpecField(
            key: 'formFactor',
            label: 'Form Factor',
            options: ['SO-DIMM', 'DIMM', 'M.2 2280', '2.5" SATA'],
          ),
          CategorySpecField(
            key: 'compatibility',
            label: 'Compatibility',
            hint: 'e.g. Laptop DDR4 / Desktop',
          ),
        ],
      ElectronicsCategoryType.chargersAdapters => const [
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Output Voltage',
            unit: 'V',
            hint: 'e.g. 5, 12, 19, 20',
            isNumeric: true,
            options: ['5', '9', '12', '19', '20'],
          ),
          CategorySpecField(
            key: 'outputCurrentA',
            label: 'Output Current',
            unit: 'A',
            hint: 'e.g. 2, 3.25',
            isNumeric: true,
            options: ['1', '2', '3', '3.25', '4.5'],
          ),
          CategorySpecField(
            key: 'wattageW',
            label: 'Wattage',
            unit: 'W',
            hint: 'e.g. 36, 45, 65, 90',
            isNumeric: true,
            options: ['18', '36', '45', '65', '90', '100'],
          ),
          CategorySpecField(
            key: 'connectorType',
            label: 'Connector Type',
            options: [
              'USB-C PD',
              'Barrel 5.5x2.5mm',
              'Barrel 5.5x2.1mm',
              'Slim Tip',
              'MagSafe',
            ],
          ),
          CategorySpecField(
            key: 'polarity',
            label: 'Polarity',
            options: [
              'Center-Positive',
              'Center-Negative',
              'USB-C Standard',
            ],
          ),
          CategorySpecField(
            key: 'compatibility',
            label: 'Compatibility',
            hint: 'e.g. USB-C Laptops / Routers',
          ),
        ],
      ElectronicsCategoryType.powerSupplies => const [
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Output Voltage',
            unit: 'V',
            hint: 'e.g. 5, 12, 24, 48',
            isNumeric: true,
            options: ['5', '12', '24', '48'],
          ),
          CategorySpecField(
            key: 'outputCurrentA',
            label: 'Current Capacity',
            unit: 'A',
            hint: 'e.g. 5, 10, 20',
            isNumeric: true,
            options: ['2', '5', '10', '20'],
          ),
          CategorySpecField(
            key: 'wattageW',
            label: 'Wattage',
            unit: 'W',
            hint: 'e.g. 60, 120, 450',
            isNumeric: true,
            options: ['60', '120', '240', '450', '650'],
          ),
          CategorySpecField(
            key: 'acDcType',
            label: 'AC/DC Type',
            options: ['AC-to-DC', 'DC-to-DC', 'ATX Multi-Rail'],
          ),
          CategorySpecField(
            key: 'formFactor',
            label: 'Form Factor',
            options: [
              'Open Frame / Metal Cage',
              'ATX',
              'SFX',
              'DIN Rail',
              'Bench Supply',
            ],
          ),
          CategorySpecField(
            key: 'polarity',
            label: 'Polarity',
            options: ['Center-Positive', 'Center-Negative', 'Screw Terminal'],
          ),
        ],
      ElectronicsCategoryType.batteries => const [
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Nominal Voltage',
            unit: 'V',
            hint: 'e.g. 3.7, 7.4, 11.1, 12',
            isNumeric: true,
            options: ['3.7', '7.4', '11.1', '12', '14.8'],
          ),
          CategorySpecField(
            key: 'capacityMah',
            label: 'Capacity',
            unit: 'mAh',
            hint: 'e.g. 2200, 2600, 5000',
            isNumeric: true,
            options: ['1200', '2200', '2600', '3500', '5000'],
          ),
          CategorySpecField(
            key: 'chemistry',
            label: 'Chemistry',
            options: ['Li-Ion', 'LiPo', 'LiFePO4', 'NiMH', 'Lead-Acid'],
          ),
          CategorySpecField(
            key: 'formFactor',
            label: 'Cell / Pack Form',
            options: ['18650', '21700', 'Pouch Cell', 'Laptop Pack', 'SLA'],
          ),
        ],
      ElectronicsCategoryType.coolingComponents => const [
          CategorySpecField(
            key: 'fanSizeMm',
            label: 'Fan Size',
            unit: 'mm',
            hint: 'e.g. 40, 80, 120, 140',
            isNumeric: true,
            options: ['40', '60', '80', '92', '120', '140'],
          ),
          CategorySpecField(
            key: 'connectorType',
            label: 'Connector',
            options: ['4-Pin PWM', '3-Pin', '2-Pin JST', 'Molex'],
          ),
          CategorySpecField(
            key: 'rpm',
            label: 'RPM',
            unit: 'RPM',
            hint: 'e.g. 1200, 1800',
            isNumeric: true,
          ),
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Voltage',
            unit: 'V',
            isNumeric: true,
            options: ['5', '12', '24'],
          ),
          CategorySpecField(
            key: 'compatibility',
            label: 'Compatibility',
            hint: 'e.g. Desktop ATX / Server / Laptop',
          ),
        ],
      ElectronicsCategoryType.circuitBoards => const [
          CategorySpecField(
            key: 'mcuChipset',
            label: 'MCU / Chipset',
            hint: 'e.g. ESP32-S3, STM32F4, ATmega328P',
            options: ['ESP32', 'ESP32-S3', 'STM32', 'RP2040', 'ATmega328P'],
          ),
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Operating Voltage',
            unit: 'V',
            isNumeric: true,
            options: ['3.3', '5', '12'],
          ),
          CategorySpecField(
            key: 'connectorType',
            label: 'Interface',
            options: ['USB-C', 'Micro-USB', 'GPIO Headers', 'SWD / JTAG'],
          ),
          CategorySpecField(
            key: 'formFactor',
            label: 'Form Factor',
            hint: 'e.g. DevKitC, Feather, Uno',
          ),
        ],
      ElectronicsCategoryType.cablesConnectors => const [
          CategorySpecField(
            key: 'connectorType',
            label: 'Connector Type',
            options: [
              'USB-C to USB-C',
              'HDMI',
              'DisplayPort',
              'DC Barrel 5.5x2.1mm',
              'JST-XH',
              'SATA Data',
            ],
          ),
          CategorySpecField(
            key: 'cableLengthM',
            label: 'Cable Length',
            unit: 'm',
            hint: 'e.g. 0.5, 1.0, 2.0',
            isNumeric: true,
            options: ['0.5', '1.0', '1.5', '2.0', '3.0'],
          ),
          CategorySpecField(
            key: 'standard',
            label: 'Supported Standard',
            options: ['USB-C PD 100W', 'USB 3.2', 'HDMI 2.1', 'DP 1.4', 'Cat6'],
          ),
        ],
      ElectronicsCategoryType.displaysPeripherals => const [
          CategorySpecField(
            key: 'screenSizeInch',
            label: 'Screen Size',
            unit: 'inch',
            hint: 'e.g. 0.96, 7, 15.6, 24',
            isNumeric: true,
            options: ['0.96', '7', '14', '15.6', '24'],
          ),
          CategorySpecField(
            key: 'resolution',
            label: 'Resolution',
            options: ['128x64', '1366x768', '1920x1080', '2560x1440', '4K'],
          ),
          CategorySpecField(
            key: 'connectorType',
            label: 'Connector Type',
            options: ['30-Pin eDP', '40-Pin eDP', 'HDMI', 'LVDS', 'I2C / SPI'],
          ),
        ],
      ElectronicsCategoryType.sensorsModules => const [
          CategorySpecField(
            key: 'sensorType',
            label: 'Sensor / Module Type',
            hint: 'e.g. Environmental, IMU, Relay, Buck Converter',
          ),
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Supply Voltage',
            unit: 'V',
            isNumeric: true,
            options: ['3.3', '5', '12'],
          ),
          CategorySpecField(
            key: 'protocol',
            label: 'Communication Protocol',
            options: ['I2C', 'SPI', 'UART', 'Analog', 'PWM', 'Digital'],
          ),
        ],
      ElectronicsCategoryType.otherElectronics => const [
          CategorySpecField(
            key: 'outputVoltageV',
            label: 'Operating Voltage',
            unit: 'V',
            isNumeric: true,
          ),
          CategorySpecField(
            key: 'formFactor',
            label: 'Package / Form Factor',
            hint: 'e.g. TO-220, DIP-8, Module',
          ),
          CategorySpecField(
            key: 'compatibility',
            label: 'Compatibility / Notes',
            hint: 'Target device or circuit notes',
          ),
        ],
    };
  }
}

enum ListingConditionType {
  likeNew('like_new', 'Like New'),
  goodWorking('good_working', 'Good Working'),
  forParts('for_parts', 'For Parts'),
  untested('untested', 'Untested');

  const ListingConditionType(this.key, this.label);
  final String key;
  final String label;

  static ListingConditionType fromKey(String? key) {
    return ListingConditionType.values.firstWhere(
      (c) => c.key == key,
      orElse: () => ListingConditionType.goodWorking,
    );
  }
}

enum PricingMode {
  free('free', 'Free'),
  fixed('fixed', 'Fixed Price (INR)'),
  negotiable('negotiable', 'Negotiable (INR)');

  const PricingMode(this.key, this.label);
  final String key;
  final String label;

  static PricingMode fromKey(String? key) {
    return PricingMode.values.firstWhere(
      (p) => p.key == key,
      orElse: () => PricingMode.free,
    );
  }
}

enum ListingSortOption {
  bestCompatibility('best_compatibility', 'Best Compatibility'),
  nearest('nearest', 'Nearest Components'),
  lowestPrice('lowest_price', 'Lowest Price First'),
  highestPrice('highest_price', 'Highest Price First'),
  freeFirst('free_first', 'Free Components First'),
  highestRated('highest_rated', 'Highest Rated Providers'),
  newest('newest', 'Newest Listings');

  const ListingSortOption(this.key, this.label);
  final String key;
  final String label;
}
