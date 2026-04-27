#!/usr/bin/env bash
set -euo pipefail

echo "=== 校园二手交易平台 本地运行条件检查 (Linux/macOS) ==="

check_path() {
  local path="$1"
  local type="$2"
  local label="$3"

  if [[ "$type" == "file" && -f "$path" ]]; then
    echo "[OK] $label -> $path"
    return 0
  fi

  if [[ "$type" == "dir" && -d "$path" ]]; then
    echo "[OK] $label -> $path"
    return 0
  fi

  echo "[MISS] $label -> $path"
  return 1
}

ok=true
check_path "pom.xml" file "Maven 配置" || ok=false
check_path "src/main/resources/application.yaml" file "后端配置" || ok=false
check_path "sql/pro_secondhand.sql" file "主库 SQL" || ok=false
check_path "vue/package.json" file "前端 package" || ok=false
check_path "files" dir "图片目录" || ok=false
check_path "files/supplement-campus-system" dir "补充图片目录" || ok=false
check_path "scripts/copy-supplement-images.sh" file "补充图片复制脚本(SH)" || ok=false

if [[ "$ok" == "true" ]]; then
  echo "[OK] 项目目录结构检查通过"
else
  echo "[WARN] 项目目录存在缺失，请先修复再启动"
fi

echo
echo "=== 工具链检查 ==="
for cmd in mvn node npm mysql; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] 命令可用: $cmd"
  else
    echo "[MISS] 命令不可用: $cmd"
  fi
done

echo
echo "=== 下一步建议命令 ==="
echo "1) 创建数据库:"
echo "   mysql -uroot -p -e \"CREATE DATABASE IF NOT EXISTS pro_secondhand CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\""
echo "2) 导入主库 SQL:"
echo "   mysql -uroot -p pro_secondhand < sql/pro_secondhand.sql"
echo "3) 复制补充图片:"
echo "   bash scripts/copy-supplement-images.sh"
echo "4) 可选导入补充商品 SQL:"
echo "   mysql -uroot -p pro_secondhand < sql/migrations/import_supplement_goods.sql"
echo "5) 后端构建并启动:"
echo "   mvn -DskipTests package"
echo "   mvn spring-boot:run"
echo "6) 前端安装并启动:"
echo "   cd vue"
echo "   npm install"
echo "   npm run dev"
