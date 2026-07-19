#!/bin/bash

# Sökväg till din Nextcloud Docker Compose-mapp
FOLDER="/home/jhcit/raid/nextcloud_storage"

case "$1" in
    start)
        echo "🚀 Startar Nextcloud..."
        cd "$FOLDER" && docker compose up -d
        ;;
    stop)
        echo "🛑 Stänger av Nextcloud säkert..."
        cd "$FOLDER" && docker compose down
        ;;
    restart)
        echo "🔄 Gör en ren omstart av Nextcloud och rensar nätverk..."
        cd "$FOLDER" && docker compose down
        docker network prune -f
        docker compose up -d
        echo "✨ Omstart klar!"
        ;;
    status)
        echo "📊 Status för Nextcloud-containrar:"
        cd "$FOLDER" && docker compose ps
        ;;
    *)
        echo "Användning: $0 {start|stop|restart|status}"
        exit 1
esac

