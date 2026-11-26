import 'package:heavens_architecture/core/storage/key_value_storage.dart';

/// `null` off the web: there is no browser session storage here.
KeyValueStorage? createBrowserSessionStorage() => null;
