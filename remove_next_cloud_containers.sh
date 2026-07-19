#!/bin/bash

sudo docker stop nextcloud-aio-mastercontainer
sudo docker rm nextcloud-aio-mastercontainer
sudo docker volume rm nextcloud_aio_mastercontainer

