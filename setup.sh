#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Error: No argument provided."
    echo "Usage: $0 KEY"
    exit 1
fi

sudo curl -fsSL https://get.docker.com | sh

mkdir -p /opt/remnanode

touch /opt/remnanode/docker-compose.yml
echo "
services:
    remnanode:
        container_name: remnanode
        hostname: remnanode
        image: remnawave/node:latest
        restart: always
        network_mode: host
        env_file:
            - .env
" &> /opt/remnanode/docker-compose.yml

echo "
APP_PORT=2222
$1
" &> /opt/remnanode/.env

echo "Please goto /opt/remnanode/ and execute docker compose up -d"
