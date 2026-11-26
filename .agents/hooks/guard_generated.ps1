# PreToolUse hook: blocks direct edits/writes to generated *.g.dart and *.freezed.dart files.
$ErrorActionPreference = 'SilentlyContinue'
try {
  $raw = [Console]::In.ReadToEnd()
  if (-not $raw) {
    Write-Output '{"decision":"allow"}'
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
    Write-Output '{"decision":"allow"}'
    exit 0
  }

  if (-not [System.IO.Path]::IsPathRooted($file) -and $payload.cwd) {
    $file = Join-Path ([string]$payload.cwd) $file
  }

  $heavensRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path.TrimEnd('\', '/')
  $normalized = $file.Replace('/', '\')

  if ($normalized.StartsWith($heavensRoot + '\', [System.StringComparison]::OrdinalIgnoreCase) -and
      ($normalized -like '*.g.dart' -or $normalized -like '*.freezed.dart')) {
    $resp = @{
      decision = 'deny'
      reason   = 'Generated files (*.g.dart, *.freezed.dart) must not be edited directly. Edit the source file and run the codegen skill instead.'
    } | ConvertTo-Json -Compress
    Write-Output $resp
    exit 0
  }
} catch {
  Write-Output '{"decision":"allow"}'
  exit 0
}

Write-Output '{"decision":"allow"}'
exit 0
