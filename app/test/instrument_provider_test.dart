import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbotify/src/state/instrument_provider.dart';

void main() {
  test('selects a built-in instrument profile', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(instrumentProvider).id, 'piano');
    container.read(instrumentProvider.notifier).select('violin');
    expect(container.read(instrumentProvider).id, 'violin');
    expect(container.read(instrumentProvider).name, 'Violin');
  });

  test('ignores unknown instrument ids', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(instrumentProvider.notifier).select('theremin');
    expect(container.read(instrumentProvider).id, 'piano');
  });
}
