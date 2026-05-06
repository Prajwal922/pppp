#!/bin/bash
set -e

cd /home/ubuntu/deploy
git pull origin main

docker rm -f app || true
docker build -t app .
docker run -d -p 80:80 --name app app
