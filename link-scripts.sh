#!/bin/bash

# Se till att skriptet körs som root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Error: Vänligen kör detta skript med sudo."
  exit 1
fi

echo "=========================================="
echo " Script Linker Utility"
echo "=========================================="

TARGET_DIR="/usr/local/bin"
echo "🔗 Söker efter skript i undermappar för att länka i $TARGET_DIR..."

SCRIPT_COUNT=0

# Hitta alla .sh-filer i undermappar (djup 2 eller mer)
while read -r sub_script; do
    SCRIPT_NAME=$(basename "$sub_script")
    
    # Gör originalfilen exekverbar
    chmod +x "$sub_script"
    
    # Skapa den symboliska länken i /usr/local/bin
    ln -sf "$(realpath "$sub_script")" "$TARGET_DIR/$SCRIPT_NAME"
    echo "✅ Länkad: $SCRIPT_NAME -> $sub_script"
    ((SCRIPT_COUNT++))
done < <(find . -mindepth 2 -name "*.sh" -type f)

echo "------------------------------------------"
if [ "$SCRIPT_COUNT" -eq 0 ]; then
    echo "ℹ️ Inga skript (.sh) hittades i undermapparna."
else
    echo "🔗 Klart! Länkade $SCRIPT_COUNT skript till $TARGET_DIR."
fi
echo "=========================================="

