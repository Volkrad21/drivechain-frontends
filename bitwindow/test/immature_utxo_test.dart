import 'package:bitwindow/providers/transactions_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sidechain_core/gen/wallet/v1/wallet.pb.dart';

void main() {
  test('matches an immature mining reward by transaction id', () {
    final utxo = UnspentOutput(output: 'coinbase-tx:0');

    expect(isImmatureCoinbaseOutput(utxo, {'coinbase-tx'}), isTrue);
    expect(isImmatureCoinbaseOutput(utxo, {'another-tx'}), isFalse);
  });
}

