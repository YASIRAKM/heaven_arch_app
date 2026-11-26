# Import-boundary check for Heavens Architecture.
# Usage (from anywhere):
#   powershell -NoProfile -ExecutionPolicy Bypass -File .agents\skills\verify\check_boundaries.ps1 [-Root <project dir>]
# Exit code 0 = clean, 1 = violations found (each printed as path:line: import).
param(
  [string]$Root = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
)

$ErrorActionPreference = 'Stop'
$lib = Join-Path $Root 'lib'
$features = Join-Path $lib 'features'
$violations = 0

function Get-RelPath([string]$full) {
  return $full.Substring($Root.Length).TrimStart('\', '/') -replace '\\', '/'
}

# Rule 1: a feature may import another feature's domain only (architecture.md).
Write-Output '== cross-feature data/presentation/di imports (lib/features) =='
$crossPattern = "^\s*(import|export)\s+['""]package:heavens_architecture/features/([a-z0-9_]+)/(data|presentation|di)/"
Get-ChildItem -Path $features -Recurse -Filter *.dart -File |
  Where-Object { $_.Name -notlike '*.g.dart' -and $_.Name -notlike '*.freezed.dart' } |
  ForEach-Object {
    $rel = Get-RelPath $_.FullName
    $owner = ($rel -split '/')[2]
    Select-String -Path $_.FullName -Pattern $crossPattern | ForEach-Object {
      if ($_.Matches[0].Groups[2].Value -ne $owner) {
        Write-Output ("{0}:{1}: {2}" -f $rel, $_.LineNumber, $_.Line.Trim())
        $script:violations++
      }
    }
  }
Write-Output '(end)'

# Rule 2: shared/ and core/ must not import any feature's data/presentation/di.
Write-Output '== shared/core importing feature data/presentation/di =='
$sharedPattern = "^\s*(import|export)\s+['""]package:heavens_architecture/features/[a-z0-9_]+/(data|presentation|di)/"
foreach ($dir in @('shared', 'core')) {
  $path = Join-Path $lib $dir
  if (-not (Test-Path $path)) { continue }
  Get-ChildItem -Path $path -Recurse -Filter *.dart -File |
    Where-Object { $_.Name -notlike '*.g.dart' -and $_.Name -notlike '*.freezed.dart' } |
    ForEach-Object {
      $rel = Get-RelPath $_.FullName
      Select-String -Path $_.FullName -Pattern $sharedPattern | ForEach-Object {
        Write-Output ("{0}:{1}: {2}" -f $rel, $_.LineNumber, $_.Line.Trim())
        $script:violations++
      }
    }
}
Write-Output '(end)'

# Rule 3: any domain/ folder under lib/ is pure Dart: no Flutter, Riverpod or Dio.
Write-Output '== domain importing flutter/riverpod/dio (lib/**/domain) =='
$domainPattern = "^\s*(import|export)\s+['""]package:(flutter|flutter_riverpod|riverpod|riverpod_annotation|hooks_riverpod|dio)/"
Get-ChildItem -Path $lib -Recurse -Filter *.dart -File |
  Where-Object { ($_.FullName -replace '\\', '/') -match '/domain/' } |
  Where-Object { $_.Name -notlike '*.g.dart' -and $_.Name -notlike '*.freezed.dart' } |
  ForEach-Object {
    $rel = Get-RelPath $_.FullName
    Select-String -Path $_.FullName -Pattern $domainPattern | ForEach-Object {
      Write-Output ("{0}:{1}: {2}" -f $rel, $_.LineNumber, $_.Line.Trim())
      $script:violations++
    }
  }
Write-Output '(end)'

# Rule 4: no relative imports in lib/ (code-style.md). Also stops rules 1-3 being bypassed with '../'.
Write-Output '== relative imports (lib) =='
$relativePattern = "^\s*(import|export)\s+['""]\.\.?/"
Get-ChildItem -Path $lib -Recurse -Filter *.dart -File |
  Where-Object { $_.Name -notlike '*.g.dart' -and $_.Name -notlike '*.freezed.dart' } |
  ForEach-Object {
    $rel = Get-RelPath $_.FullName
    Select-String -Path $_.FullName -Pattern $relativePattern | ForEach-Object {
      Write-Output ("{0}:{1}: {2}" -f $rel, $_.LineNumber, $_.Line.Trim())
      $script:violations++
    }
  }
Write-Output '(end)'

if ($violations -gt 0) {
  Write-Output "FAIL: $violations import-boundary violation(s)."
  exit 1
}
Write-Output 'PASS: no import-boundary violations.'
exit 0
