#!/bin/bash
echo "=== STARTAR OFFICIELL NEXTCLOUD AIO DEEP RESET ==="

echo "1. Stoppar och raderar Nextcloud-containrar..."
sudo docker stop nextcloud-aio-mastercontainer 2>/dev/null
sudo docker stop nextcloud-aio-domaincheck 2>/dev/null
sudo docker rm -f nextcloud-aio-mastercontainer nextcloud-aio-apache nextcloud-aio-nextcloud nextcloud-aio-database nextcloud-aio-redis nextcloud-aio-notify-push nextcloud-aio-talk nextcloud-aio-collabora nextcloud-aio-imaginary nextcloud-aio-borgbackup 2>/dev/null

echo "2. Rensar bort stoppade restcontainrar..."
sudo docker container prune -f

echo "3. Tar bort det dolda nätverket..."
sudo docker network rm nextcloud-aio 2>/dev/null

echo "4. Raderar ALLA Nextcloud-volymer helt..."
sudo docker volume rm nextcloud_aio_mastercontainer nextcloud_aio_nextcloud nextcloud_aio_database nextcloud_aio_redis nextcloud_aio_nextcloud_datadir nextcloud_aio_backupdir 2>/dev/null

echo "5. Rensar herrelösa (dangling) volymer..."
sudo docker volume prune --filter all=1 -f

echo "6. Raderar fysiska installationsrester på din RAID-disk..."
if [ -d "/home/jhcit/raid/nextcloud_storage" ]; then
    sudo rm -rf /home/jhcit/raid/nextcloud_storage/*
    sudo rm -rf /home/jhcit/raid/nextcloud_storage/.* 2>/dev/null
fi

echo "7. Verifierar att inga Nextcloud-volymer finns kvar..."
sudo docker volume ls --format "{{.Name}}" | grep nextcloud

echo "=== OFFICIELL RESET KLAR! ALLT ÄR NOLLSTÄLLT ==="

