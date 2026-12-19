import '../generated/protocol.dart';

/// Deterministic electronics component specification extractor used by the
/// Scan screen. Parses label text / photo metadata / OCR notes into structured
/// category & electrical specifications for the user to review and edit.
class ScanRecognizer {
  ScanRecognizer._();

  static ScanSuggestionDto analyze({
    required String fileName,
    required String hintText,
  }) {
    final combined = '$fileName $hintText'.trim();
    final lower = combined.toLowerCase();
    final specs = <String, String>{};

    // Extract common electrical parameters
    final voltMatch = RegExp(r'(\d+(?:\.\d+)?)\s*v\b').firstMatch(lower);
    final ampMatch = RegExp(r'(\d+(?:\.\d+)?)\s*a\b').firstMatch(lower);
    final wattMatch = RegExp(r'(\d+(?:\.\d+)?)\s*w\b').firstMatch(lower);
    final mahMatch = RegExp(r'(\d{3,5})\s*mah').firstMatch(lower);
    final gbMatch = RegExp(r'(\d{1,4})\s*gb').firstMatch(lower);
    final mhzMatch = RegExp(r'(\d{3,4})\s*mhz').firstMatch(lower);
    final mmMatch = RegExp(r'(\d{2,3})\s*mm').firstMatch(lower);
    final inchMatch = RegExp(r'(\d{1,2}(?:\.\d)?)\s*(?:inch|")').firstMatch(lower);

    String category = 'other_electronics';
    String title = hintText.trim().isNotEmpty
        ? hintText.trim()
        : 'Electronic Component';
    String note =
        'Review and refine the extracted electrical specifications before publishing.';

    if (lower.contains('ddr') ||
        lower.contains('ram') ||
        lower.contains('ssd') ||
        lower.contains('nvme') ||
        lower.contains('sodimm')) {
      category = 'memory_storage';
      final ddr = RegExp(r'ddr[345]').firstMatch(lower)?.group(0)?.toUpperCase();
      if (ddr != null) specs['ddrGeneration'] = ddr;
      if (gbMatch != null) specs['capacityGb'] = gbMatch.group(1)!;
      if (mhzMatch != null) specs['frequencyMhz'] = mhzMatch.group(1)!;
      if (lower.contains('so-dimm') || lower.contains('sodimm') || lower.contains('laptop')) {
        specs['formFactor'] = 'SO-DIMM';
      } else if (lower.contains('dimm')) {
        specs['formFactor'] = 'DIMM';
      }
      if (hintText.trim().isEmpty) {
        title = '${specs['capacityGb'] ?? '8'} GB ${ddr ?? 'DDR4'} RAM Module';
      }
      note = 'Detected Memory & Storage specs from input. Confirm DDR generation and capacity.';
    } else if (lower.contains('charger') || lower.contains('adapter') || lower.contains('pd')) {
      category = 'chargers_adapters';
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (ampMatch != null) specs['outputCurrentA'] = ampMatch.group(1)!;
      if (wattMatch != null) specs['wattageW'] = wattMatch.group(1)!;
      if (lower.contains('usb-c') || lower.contains('type-c')) {
        specs['connectorType'] = 'USB-C PD';
      } else if (lower.contains('barrel') || lower.contains('5.5')) {
        specs['connectorType'] = 'Barrel 5.5x2.5mm';
      }
      specs['polarity'] = 'Center-Positive';
      if (hintText.trim().isEmpty) {
        title = '${specs['wattageW'] ?? '65'}W Power Adapter';
      }
      note = 'Detected Charger/Adapter parameters. Verify output voltage, current, and polarity.';
    } else if (lower.contains('psu') || lower.contains('smps') || lower.contains('power supply')) {
      category = 'power_supplies';
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (ampMatch != null) specs['outputCurrentA'] = ampMatch.group(1)!;
      if (wattMatch != null) specs['wattageW'] = wattMatch.group(1)!;
      specs['acDcType'] = 'AC-to-DC';
      if (hintText.trim().isEmpty) {
        title = '${specs['outputVoltageV'] ?? '12'}V Switching Power Supply';
      }
      note = 'Detected Power Supply specs. Confirm voltage, current capacity, and form factor.';
    } else if (lower.contains('battery') || lower.contains('18650') || lower.contains('lipo') || lower.contains('li-ion')) {
      category = 'batteries';
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (mahMatch != null) specs['capacityMah'] = mahMatch.group(1)!;
      if (lower.contains('lipo')) {
        specs['chemistry'] = 'LiPo';
      } else if (lower.contains('lifepo4')) {
        specs['chemistry'] = 'LiFePO4';
      } else {
        specs['chemistry'] = 'Li-Ion';
      }
      if (hintText.trim().isEmpty) {
        title = '${specs['chemistry']} Battery Pack';
      }
      note = 'Detected Battery specs. Confirm chemistry, nominal voltage, and tested capacity.';
    } else if (lower.contains('fan') || lower.contains('cooler') || lower.contains('heatsink') || lower.contains('pwm')) {
      category = 'cooling_components';
      if (mmMatch != null) specs['fanSizeMm'] = mmMatch.group(1)!;
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (lower.contains('4-pin') || lower.contains('pwm')) {
        specs['connectorType'] = '4-Pin PWM';
      } else if (lower.contains('3-pin')) {
        specs['connectorType'] = '3-Pin';
      } else if (lower.contains('2-pin')) {
        specs['connectorType'] = '2-Pin';
      }
      if (hintText.trim().isEmpty) {
        title = '${specs['fanSizeMm'] ?? '120'}mm Cooling Fan';
      }
      note = 'Detected Cooling Component specs. Verify mounting size and connector pinout.';
    } else if (lower.contains('esp32') || lower.contains('arduino') || lower.contains('stm32') || lower.contains('pcb') || lower.contains('board') || lower.contains('controller')) {
      category = 'circuit_boards';
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (lower.contains('esp32')) specs['mcuChipset'] = 'ESP32';
      if (lower.contains('stm32')) specs['mcuChipset'] = 'STM32';
      if (lower.contains('arduino')) specs['mcuChipset'] = 'ATmega328P';
      note = 'Detected Circuit Board / Controller. Confirm operating voltage and interface.';
    } else if (lower.contains('cable') || lower.contains('hdmi') || lower.contains('displayport') || lower.contains('connector')) {
      category = 'cables_connectors';
      if (lower.contains('hdmi')) specs['connectorType'] = 'HDMI';
      if (lower.contains('usb-c')) specs['connectorType'] = 'USB-C';
      if (lower.contains('displayport')) specs['connectorType'] = 'DisplayPort';
      note = 'Detected Cable / Connector. Verify connector ends, length, and standard.';
    } else if (lower.contains('display') || lower.contains('screen') || lower.contains('lcd') || lower.contains('oled') || lower.contains('monitor') || lower.contains('edp')) {
      category = 'displays_peripherals';
      if (inchMatch != null) specs['screenSizeInch'] = inchMatch.group(1)!;
      if (lower.contains('1080')) specs['resolution'] = '1920x1080';
      if (lower.contains('edp')) specs['connectorType'] = '30-Pin eDP';
      if (lower.contains('hdmi')) specs['connectorType'] = 'HDMI';
      note = 'Detected Display / Peripheral. Verify panel size, resolution, and connector.';
    } else if (lower.contains('sensor') || lower.contains('bme280') || lower.contains('i2c') || lower.contains('spi') || lower.contains('module')) {
      category = 'sensors_modules';
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (lower.contains('i2c')) specs['protocol'] = 'I2C';
      if (lower.contains('spi')) specs['protocol'] = 'SPI';
      note = 'Detected Sensor / Electronic Module. Confirm supply voltage and protocol.';
    } else {
      if (voltMatch != null) specs['outputVoltageV'] = voltMatch.group(1)!;
      if (ampMatch != null) specs['outputCurrentA'] = ampMatch.group(1)!;
      if (wattMatch != null) specs['wattageW'] = wattMatch.group(1)!;
    }

    return ScanSuggestionDto(
      suggestedTitle: title,
      suggestedCategoryKey: category,
      suggestedSpecs: specs,
      confidenceNote: note,
    );
  }
}
