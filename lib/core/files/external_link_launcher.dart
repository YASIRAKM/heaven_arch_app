import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a link outside the app: the browser, or the app that handles it.
/// Used for signed export download URLs and public share links.
// ignore: one_member_abstracts, a seam so tests never open a browser.
abstract interface class ExternalLinkLauncher {
  /// Opens [uri]. Throws `FileAccessException` when nothing can open it.
  Future<void> open(Uri uri);
}

/// The plugin's launch call, injectable so tests never open a browser.
typedef LaunchPlatformUrl = Future<bool> Function(Uri uri);

Future<bool> _pluginLaunch(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// [ExternalLinkLauncher] over `url_launcher` (all six platforms).
final class UrlLauncherLinkLauncher implements ExternalLinkLauncher {
  const UrlLauncherLinkLauncher({LaunchPlatformUrl launch = _pluginLaunch})
    : _launch = launch;

  final LaunchPlatformUrl _launch;

  @override
  Future<void> open(Uri uri) async {
    final bool opened;
    try {
      opened = await _launch(uri);
    } on Object catch (e) {
      // Boundary: plugin errors become the one exception the contract allows.
      throw FileAccessException('Could not open $uri: $e');
    }
    if (!opened) throw FileAccessException('Nothing could open $uri');
  }
}
