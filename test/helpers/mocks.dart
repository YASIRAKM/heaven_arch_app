import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:heavens_architecture/core/logging/app_logger.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/network_info.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';
import 'package:mocktail/mocktail.dart';

class MockApiClient extends Mock implements ApiClient {}

class MockNetworkInfo extends Mock implements NetworkInfo {}

class MockKeyValueStorage extends Mock implements KeyValueStorage {}

class MockAppLogger extends Mock implements AppLogger {}

class MockConnectivity extends Mock implements Connectivity {}
