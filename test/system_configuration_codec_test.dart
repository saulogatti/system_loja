import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/data/converter/system_configuration_codec.dart';

void main() {
  Map<String, dynamic> encodeThenDecode(SystemConfiguration configuration) =>
      jsonDecode(jsonEncode(SystemConfigurationCodec.toJson(configuration)))
          as Map<String, dynamic>;

  test('JSON roundtrip keeps security and maintenance fields', () {
    final original = SystemConfiguration(
      priceConfiguration: PriceConfiguration.defaultConfiguration(),
      isAutoCleanEnabled: true,
      logRetentionDays: 30,
      isPasswordRequired: true,
      lockTimeoutMinutes: 45,
      isMultiUserEnabled: true,
    );

    final restored = SystemConfigurationCodec.fromJson(encodeThenDecode(original));

    expect(restored.isAutoCleanEnabled, isTrue);
    expect(restored.logRetentionDays, 30);
    expect(restored.isPasswordRequired, isTrue);
    expect(restored.lockTimeoutMinutes, 45);
    expect(restored.isMultiUserEnabled, isTrue);
  });

  test('JSON without the new keys uses domain defaults', () {
    final json =
        encodeThenDecode(
            SystemConfiguration(priceConfiguration: PriceConfiguration.defaultConfiguration()),
          )
          ..remove('isAutoCleanEnabled')
          ..remove('logRetentionDays')
          ..remove('isPasswordRequired')
          ..remove('lockTimeoutMinutes')
          ..remove('isMultiUserEnabled');

    final restored = SystemConfigurationCodec.fromJson(json);

    expect(restored.isAutoCleanEnabled, isFalse);
    expect(restored.logRetentionDays, 90);
    expect(restored.isPasswordRequired, isFalse);
    expect(restored.lockTimeoutMinutes, 15);
    expect(restored.isMultiUserEnabled, isFalse);
  });
}
