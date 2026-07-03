## fix_issues.ps1 - Automated Flutter project cleanup (robust version)
# This script performs the following actions on the Flutter project located at $projectRoot:
# 1. Ensure every Dart file that uses `.withValues(` imports the color extension.
# 2. Replace all deprecated `.withOpacity(` calls with `.withValues(opacity:`.
# 3. Rename Groq API key constants to lowerCamelCase and update all references.
# 4. Remove unused `super.key` constructor arguments.
# 5. Run `flutter pub get` and `flutter analyze` to verify the cleanup.

$projectRoot = "C:/Users/cleme/OneDrive/Desktop/flutter/multi_ai_flutter"

# Helper function to ensure import exists
function Ensure-Import($filePath) {
    $lines = Get-Content $filePath
    if ($lines -join "`n" -match "\.withValues\(") {
        $hasImport = $lines -match "import '../extensions/color_extension.dart';"
        if (-not $hasImport) {
            # Insert after the last import statement (or at line 0 if none)
            $lastImportIdx = -1
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match "^import ".*")") {
                    $lastImportIdx = $i
                }
            }
            $insertIdx = $lastImportIdx + 1
            $newLines = @()
            if ($insertIdx -gt 0) { $newLines += $lines[0..($insertIdx-1)] }
            $newLines += "import '../extensions/color_extension.dart';"
            if ($insertIdx -lt $lines.Length) { $newLines += $lines[$insertIdx..($lines.Length-1)] }
            $newLines | Set-Content $filePath -Encoding utf8
        }
    }
}

# 1. Replace `.withOpacity(` with `.withValues(opacity:` across all Dart files
Get-ChildItem -Path $projectRoot -Recurse -Include "*.dart" | ForEach-Object {
    $file = $_.FullName
    $content = Get-Content $file -Raw
    if ($content -match "\\.withOpacity\\(") {
        $new = $content -replace "\\.withOpacity\\(([^)]+)\\)", ".withValues(opacity: `$1)"
        $new | Set-Content $file -Encoding utf8
    }
    # Ensure import after replacement
    Ensure-Import $file
}

# 2. Rename Groq API key constants in api_config.dart and update references
$apiConfig = Join-Path $projectRoot "lib/services/api_config.dart"
(Get-Content $apiConfig) -replace "const String GROQ_API_KEY_1", "const String groqApiKey1" | Set-Content $apiConfig -Encoding utf8
(Get-Content $apiConfig) -replace "const String GROQ_API_KEY_2", "const String groqApiKey2" | Set-Content $apiConfig -Encoding utf8

# Update all references throughout the project
Get-ChildItem -Path $projectRoot -Recurse -Include "*.dart" | ForEach-Object {
    $file = $_.FullName
    $txt = Get-Content $file -Raw
    $txt = $txt -replace "GROQ_API_KEY_1", "groqApiKey1"
    $txt = $txt -replace "GROQ_API_KEY_2", "groqApiKey2"
    $txt | Set-Content $file -Encoding utf8
}

# 3. Remove unused `super.key` constructor arguments (including trailing commas)
Get-ChildItem -Path $projectRoot -Recurse -Include "*.dart" | ForEach-Object {
    $file = $_.FullName
    $txt = Get-Content $file -Raw
    $txt = $txt -replace "\s*super\.key,?", ""
    $txt | Set-Content $file -Encoding utf8
}

# 4. Run flutter commands to verify
Push-Location $projectRoot
flutter pub get
flutter analyze
Pop-Location

Write-Host "Cleanup script completed. Review the analysis output above."
