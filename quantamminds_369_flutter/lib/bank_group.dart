import 'package:quantamminds_369_client/quantamminds_369_client.dart';

/// Human-readable label for a banking group enum value.
String bankGroupLabel(BankGroup group) => switch (group) {
  BankGroup.coreBanking => 'Core Banking',
  BankGroup.treasury => 'Treasury',
  BankGroup.retail => 'Retail',
  BankGroup.corporate => 'Corporate',
  BankGroup.risk => 'Risk',
  BankGroup.compliance => 'Compliance',
  BankGroup.itSecurity => 'IT Security',
};
