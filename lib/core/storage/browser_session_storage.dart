// Per-tab browser `sessionStorage` for the web refresh token. Off the web the
// stub returns null, so shared code never imports `dart:js_interop` or
// `dart:io` directly.
export 'package:heavens_architecture/core/storage/browser_session_storage_stub.dart'
    if (dart.library.js_interop) 'package:heavens_architecture/core/storage/browser_session_storage_web.dart';
