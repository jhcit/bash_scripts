# Script to make scripts and subfolders executable and make them accessible globally

Run following command
# Gör verktygen exekverbara
chmod +x sys-linker.sh sys-unlinker.sh

# Länka in verktygen själva till /usr/local/bin
sudo ln -sf "$(realpath sys-linker.sh)" /usr/local/bin/sys-linker
sudo ln -sf "$(realpath sys-unlinker.sh)" /usr/local/bin/sys-unlinker
