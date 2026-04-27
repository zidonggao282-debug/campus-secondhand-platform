$ErrorActionPreference = "Stop"

function Test-RequiredPath {
    param(
        [string]$Path,
        [string]$Type,
        [string]$Label
    )

    $ok = $false
    if ($Type -eq 'File') {
        $ok = Test-Path -Path $Path -PathType Leaf
    } elseif ($Type -eq 'Directory') {
        $ok = Test-Path -Path $Path -PathType Container
    }

    if ($ok) {
        Write-Host "[OK] $Label -> $Path"
    } else {
        Write-Host "[MISS] $Label -> $Path"
    }

    return $ok
}

Write-Host "=== 校园二手交易平台 本地运行条件检查 (Windows) ==="

$checks = @()
$checks += Test-RequiredPath -Path "pom.xml" -Type "File" -Label "Maven 配置"
$checks += Test-RequiredPath -Path "src/main/resources/application.yaml" -Type "File" -Label "后端配置"
$checks += Test-RequiredPath -Path "sql/pro_secondhand.sql" -Type "File" -Label "主库 SQL"
$checks += Test-RequiredPath -Path "vue/package.json" -Type "File" -Label "前端 package"
$checks += Test-RequiredPath -Path "files" -Type "Directory" -Label "图片目录"
$checks += Test-RequiredPath -Path "files/supplement-campus-system" -Type "Directory" -Label "补充图片目录"
$checks += Test-RequiredPath -Path "scripts/copy-supplement-images.ps1" -Type "File" -Label "补充图片复制脚本(PS)"

if (-not ($checks -contains $false)) {
    Write-Host "[OK] 项目目录结构检查通过"
} else {
    Write-Host "[WARN] 项目目录存在缺失，请先修复再启动"
}

Write-Host "\n=== 工具链检查 ==="
$cmds = @("mvn", "node", "npm", "mysql")
foreach ($cmd in $cmds) {
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        Write-Host "[OK] 命令可用: $cmd"
    } else {
        Write-Host "[MISS] 命令不可用: $cmd"
    }
}

Write-Host "\n=== 下一步建议命令 ==="
Write-Host "1) 创建数据库:"
Write-Host "   mysql -uroot -p -e \"CREATE DATABASE IF NOT EXISTS pro_secondhand CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\""
Write-Host "2) 导入主库 SQL:"
Write-Host "   mysql -uroot -p pro_secondhand < sql/pro_secondhand.sql"
Write-Host "3) 复制补充图片:"
Write-Host "   powershell -ExecutionPolicy Bypass -File scripts/copy-supplement-images.ps1"
Write-Host "4) 可选导入补充商品 SQL:"
Write-Host "   mysql -uroot -p pro_secondhand < sql/migrations/import_supplement_goods.sql"
Write-Host "5) 后端构建并启动:"
Write-Host "   mvn -DskipTests package"
Write-Host "   mvn spring-boot:run"
Write-Host "6) 前端安装并启动:"
Write-Host "   cd vue"
Write-Host "   npm install"
Write-Host "   npm run dev"
