#!/bin/sh
docker build -t beeone/certbot-infomaniak:latest .
docker push beeone/certbot-infomaniak:latest
