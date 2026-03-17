Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$srcRoot  = Join-Path $repoRoot 'src\Firebase'

$files = Get-ChildItem -Path $srcRoot -Recurse -File -Filter *.cs

foreach ($file in $files) {
    $text = Get-Content -Path $file.FullName -Raw
    $new  = $text

    # Alle Firebase.Database.* Namespaces/Usings sauber nach Firebase.TobyFix.Database.* verschieben
    $new = $new.Replace('Firebase.Database', 'Firebase.TobyFix.Database')

    # Root-Namespace Firebase -> Firebase.TobyFix
    $new = [regex]::Replace($new, '(?m)^(\s*namespace\s+)Firebase(\s*)$', '$1Firebase.TobyFix$2')
    $new = [regex]::Replace($new, '(?m)^(\s*using\s+)Firebase(\s*;)$', '$1Firebase.TobyFix$2')

    # InternalsVisibleTo / Assembly-Strings gleich mitziehen
    $new = $new.Replace('"Firebase.Database.Tests"', '"FirebaseDatabase.net-TobyFix.Tests"')
    $new = $new.Replace('"Firebase.Tests"', '"FirebaseDatabase.net-TobyFix.Tests"')

    if ($new -ne $text) {
        Set-Content -Path $file.FullName -Value $new -Encoding UTF8
        Write-Host "Updated $($file.FullName)"
    }
}