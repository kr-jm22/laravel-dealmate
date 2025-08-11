#!/usr/bin/env bash
set -euo pipefail

# ===== 설정 =====
IGNORE_DIRS='vendor|storage|node_modules|.git'
PART_SIZE='400k'
TARGET_DIRS=('routes' 'resources' 'config' 'composer.json') # 'app'는 별도로 처리

# ===== tree 구조 저장 =====
echo "[1/3] tree.txt 생성..."
if command -v tree >/dev/null 2>&1; then
  tree -a -I "$IGNORE_DIRS" > tree.txt
else
  echo "⚠️ 'tree' 명령어가 없어 'find'로 대체합니다"
  find . -type d \
    ! -path "*/vendor*" ! -path "*/storage*" ! -path "*/node_modules*" ! -path "*/.git*" \
    > tree.txt
fi

# ===== 주요 코드 추출 =====
echo "[2/3] app/* 하위 폴더별 및 기타 대상별 code_dump 생성..."

# 2-1) app 하위 1단계 폴더별 dump (code_dump_<폴더>.txt)
if [ -d "app" ]; then
  find app -mindepth 1 -maxdepth 1 -type d | sort | while read -r sub; do
    base="$(basename "$sub")"
    dump_file="code_dump_${base}.txt"
    : > "$dump_file"
    find "$sub" \
      -type f \( -name '*.php' -o -name '*.js' -o -name '*.ts' -o -name '*.vue' -o -name '*.json' -o -name '*.md' \) \
      ! -path "*/vendor/*" ! -path "*/storage/*" ! -path "*/node_modules/*" ! -path "*/.git/*" \
    | sort \
    | while read -r f; do
        printf "\n\n===== FILE: %s =====\n" "$f" >> "$dump_file"
        nl -ba "$f" >> "$dump_file"
      done
  done
fi

# 2-2) 기타 대상(TARGET_DIRS)별 dump (code_dump_<대상>.txt)
for t in "${TARGET_DIRS[@]}"; do
  if [ -e "$t" ]; then
    dump_file="code_dump_${t//\//_}.txt"
    : > "$dump_file"
    if [ -d "$t" ]; then
      find "$t" \
        -type f \( -name '*.php' -o -name '*.js' -o -name '*.ts' -o -name '*.vue' -o -name '*.json' -o -name '*.md' \) \
        ! -path "*/vendor/*" ! -path "*/storage/*" ! -path "*/node_modules/*" ! -path "*/.git/*" \
      | sort \
      | while read -r f; do
          printf "\n\n===== FILE: %s =====\n" "$f" >> "$dump_file"
          nl -ba "$f" >> "$dump_file"
        done
    else
      # 단일 파일인 경우 그대로 담기
      printf "\n\n===== FILE: %s =====\n" "$t" >> "$dump_file"
      nl -ba "$t" >> "$dump_file"
    fi
  fi
done

# ===== 코드 분할(비활성화) =====
echo "[3/3] 분할 없이 단일 파일로 유지합니다."

echo "✅ 완료! 다음 파일들을 ChatGPT에 붙여넣으면 됩니다:"
echo "- tree.txt"
echo "- code_dump_<폴더>.txt"
