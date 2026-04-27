Param(
    [string]$SourceDir = "files/supplement-campus-system",
    [string]$TargetDir = "files",
    [switch]$Overwrite
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -Path $SourceDir -PathType Container)) {
    Write-Error "[ERROR] 源目录不存在: $SourceDir"
    exit 1
}

if (-not (Test-Path -Path $TargetDir -PathType Container)) {
    Write-Host "[INFO] 目标目录不存在，自动创建: $TargetDir"
    New-Item -ItemType Directory -Path $TargetDir | Out-Null
}

$allowedExt = @('.jpg', '.jpeg', '.png', '.webp', '.jfif', '.gif')
$pattern = '^supplement_'

$files = Get-ChildItem -Path $SourceDir -File | Where-Object {
    $_.BaseName -match $pattern -and $allowedExt -contains $_.Extension.ToLower()
}

if (-not $files -or $files.Count -eq 0) {
    Write-Host "[WARN] 未找到符合条件的补充图片（supplement_* + 指定扩展名）"
    exit 0
}

[int]$copied = 0
[int]$skipped = 0

foreach ($file in $files) {
    $targetPath = Join-Path $TargetDir $file.Name

    if (Test-Path -Path $targetPath -PathType Leaf) {
        if ($Overwrite) {
            Copy-Item -Path $file.FullName -Destination $targetPath -Force
            Write-Host "[OVERWRITE] $($file.Name)"
            $copied++
        }
        else {
            Write-Host "[SKIP] 已存在: $($file.Name)"
            $skipped++
        }
    }
    else {
        Copy-Item -Path $file.FullName -Destination $targetPath
        Write-Host "[COPY] $($file.Name)"
        $copied++
    }
}

Write-Host "[DONE] 处理完成。复制/覆盖: $copied, 跳过: $skipped"
