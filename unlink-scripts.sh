#!/bin/bash

# Se till att skriptet körs som root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Error: Vänligen kör detta skript med sudo."
  exit 1
fi

echo "=========================================="
echo " Script Unlinker Utility"
echo "=========================================="

TARGET_DIR="/usr/local/bin"
echo "🔍 Söker efter matchande symlänkar i $TARGET_DIR..."

REMOVED_COUNT=0

# Hitta alla .sh-filer i undermappar (djup 2 eller mer)
while read -r sub_script; do
    SCRIPT_NAME=$(basename "$sub_script")
    LINK_PATH="$TARGET_DIR/$SCRIPT_NAME"
    
    # Kontrollera om det finns en symlänk med det namnet i /usr/local/bin
    if [ -L "$LINK_PATH" ]; then
        RESOLVED_PATH=$(readlink -f "$LINK_PATH")
        ACTUAL_PATH=$(realpath "$sub_script")
        
        # Säkerhetskontroll: Ta bara bort länken om den pekar på just din fil
        if [ "$RESOLVED_PATH" == "$ACTUAL_PATH" ]; then
            rm "$LINK_PATH"
            echo "🗑️ Tog bort länk: $SCRIPT_NAME"
            ((REMOVED_COUNT++))
        fi
    fi
done < <(find . -mindepth 2 -name "*.sh" -type f)

echo "------------------------------------------"
if [ "$REMOVED_COUNT" -eq 0 ]; then
  echo "ℹ️ Inga matchande symlänkar hittades att ta bort."
else
  echo "✨ Klar! Tog bort $REMOVED_COUNT symlänk(ar) från $TARGET_DIR."
fi
echo "=========================================="

