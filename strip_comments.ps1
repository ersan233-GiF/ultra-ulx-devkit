$files = Get-ChildItem "E:\steam\steamapps\common\GarrysMod\发布包\Ultra ULX\lua" -Recurse -Filter "*.lua"

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $lines = $content -split "`n"
    $newLines = @()
    
    foreach ($line in $lines) {
        $trimmed = $line.Trim()
        
        # Skip empty lines
        if ([string]::IsNullOrWhiteSpace($line)) {
            continue
        }
        
        # Skip pure comment lines (starting with --)
        if ($trimmed -match '^--') {
            continue
        }
        
        # Remove inline comments
        $result = $line
        $inString = $false
        $stringChar = ""
        for ($i = 0; $i -lt $result.Length - 1; $i++) {
            $c = $result[$i]
            if ($inString) {
                if ($c -eq $stringChar) {
                    $inString = $false
                }
            } else {
                if ($c -eq '"' -or $c -eq "'") {
                    $inString = $true
                    $stringChar = $c
                } elseif ($c -eq '-' -and $result[$i+1] -eq '-') {
                    $result = $result.Substring(0, $i).TrimEnd()
                    break
                }
            }
        }
        
        if ([string]::IsNullOrWhiteSpace($result)) {
            continue
        }
        
        $newLines += $result
    }
    
    if ($newLines.Count -gt 0) {
        $newContent = $newLines -join "`r`n"
        Set-Content $file.FullName -Value $newContent -Encoding UTF8
    }
}

Write-Host "Done! Processed $($files.Count) files."
