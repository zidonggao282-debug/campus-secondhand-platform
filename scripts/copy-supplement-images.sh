#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="files/supplement-campus-system"
TARGET_DIR="files"
OVERWRITE="${OVERWRITE:-false}"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "[ERROR] 源目录不存在: $SOURCE_DIR" >&2
  exit 1
fi

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "[INFO] 目标目录不存在，自动创建: $TARGET_DIR"
  mkdir -p "$TARGET_DIR"
fi

shopt -s nullglob
copied=0
skipped=0
matched=0

for file in "$SOURCE_DIR"/supplement_*; do
  [[ -f "$file" ]] || continue
  filename="$(basename "$file")"
  ext="${filename##*.}"
  ext_lower="$(echo "$ext" | tr '[:upper:]' '[:lower:]')"

  case "$ext_lower" in
    jpg|jpeg|png|webp|jfif|gif)
      matched=1
      target="$TARGET_DIR/$filename"
      if [[ -f "$target" ]]; then
        if [[ "$OVERWRITE" == "true" ]]; then
          cp -f "$file" "$target"
          echo "[OVERWRITE] $filename"
          copied=$((copied + 1))
        else
          echo "[SKIP] 已存在: $filename"
          skipped=$((skipped + 1))
        fi
      else
        cp "$file" "$target"
        echo "[COPY] $filename"
        copied=$((copied + 1))
      fi
      ;;
    *)
      ;;
  esac
done

if [[ $matched -eq 0 ]]; then
  echo "[WARN] 未找到符合条件的补充图片（supplement_* + 指定扩展名）"
  exit 0
fi

echo "[DONE] 处理完成。复制/覆盖: $copied, 跳过: $skipped"
