# PostToolUse hook: formats edited .dart files inside heavens_architecture with Flutter's bundled Dart.
$ErrorActionPreference = 'SilentlyContinue'
try {
  $raw = [Console]::In.ReadToEnd()
  if (-not $raw) {
    Write-Output '{}'
    exit 0
  }

  $payload = $raw | ConvertFrom-Json
  $args = $payload.toolCall.args
  $file = $null
  foreach ($prop in @('Path', 'TargetFile', 'file_path', 'path')) {
    if ($args -and $args.PSObject.Properties[$prop]) {
      $val = $args.$prop
      if ($val) { $file = [string]$val; break }
    }
  }
  if (-not $file -and $payload.tool_input -and $payload.tool_input.file_path) {
    $file = [string]$payload.tool_input.file_path
  }

  if (-not $file) {
    Write-Output '{}'
    exit 0
  }

  if (-not [System.IO.Path]::IsPathRooted($file) -and $payload.cwd) {
    $file = Join-Path ([string]$payload.cwd) $file
  }

  $heavensRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path.TrimEnd('\', '/')
  $normalized = $file.Replace('/', '\')

  if (-not $normalized.StartsWith($heavensRoot + '\', [System.StringComparison]::OrdinalIgnoreCase)) {
    Write-Output '{}'
    exit 0
  }
  if ($normalized -notlike '*.dart' -or $normalized -like '*.g.dart' -or $normalized -like '*.freezed.dart') {
    Write-Output '{}'
    exit 0
  }
  if (-not (Test-Path -LiteralPath $normalized)) {
    Write-Output '{}'
    exit 0
  }

  $dart = $null
  $flutter = Get-Command flutter -ErrorAction SilentlyContinue
  if ($flutter) {
    $candidate = Join-Path (Split-Path $flutter.Source) 'dart.bat'
    if (Test-Path -LiteralPath $candidate) { $dart = $candidate }
  }
  if (-not $dart -and (Test-Path -LiteralPath 'C:\flutter\bin\dart.bat')) {
    $dart = 'C:\flutter\bin\dart.bat'
  }

  if ($dart) {
    & $dart format $normalized *> $null
  }
} catch {
  Write-Output '{}'
  exit 0
}

Write-Output '{}'
exit 0
