import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/network_info.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mocks.dart';

void main() {
  late MockConnectivity connectivity;
  late NetworkInfo networkInfo;

  setUp(() {
    connectivity = MockConnectivity();
    networkInfo = ConnectivityNetworkInfo(connectivity);
  });

  test('isConnected is true when any connection is available', () async {
    when(() => connectivity.checkConnectivity()).thenAnswer(
      (_) async => [ConnectivityResult.wifi],
    );
    expect(await networkInfo.isConnected, isTrue);
  });

  test('isConnected is false when there is no connection', () async {
    when(() => connectivity.checkConnectivity()).thenAnswer(
      (_) async => [ConnectivityResult.none],
    );
    expect(await networkInfo.isConnected, isFalse);
  });

  test('onConnectivityChanged emits distinct values', () {
    when(() => connectivity.onConnectivityChanged).thenAnswer(
      (_) => Stream.fromIterable([
        [ConnectivityResult.wifi],
        [ConnectivityResult.mobile],
        [ConnectivityResult.none],
      ]),
    );
    expect(networkInfo.onConnectivityChanged, emitsInOrder([true, false]));
  });
}
