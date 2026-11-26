# PostToolUse hook: formats the edited .dart file with Flutter's bundled Dart.
# Reads the hook payload (JSON) from stdin.
$payload = [Console]::In.ReadToEnd() | ConvertFrom-Json
$file = $payload.tool_input.file_path
if (-not $file -or $file -notlike '*.dart') { exit 0 }
if ($file -like '*.g.dart' -or $file -like '*.freezed.dart') { exit 0 }
if (-not (Test-Path $file)) { exit 0 }

$flutter = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $flutter) { exit 0 }
$dart = Join-Path (Split-Path $flutter.Source) 'dart.bat'
& $dart format $file | Out-Null
exit 0
