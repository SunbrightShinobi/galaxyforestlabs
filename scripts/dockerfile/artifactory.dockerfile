---
services:
  gitlab:
    container_name: artifactory
    network: galaxyforestlabs
    network_ip: 10.0.10.22
    restart: on-failure:5
    environment:
      - PUID=972
      - PGID=1005
      - TZ=TZ=America/New_York
      - DOCKER_MODS=linuxserver/mods:universal-calibre
      - OAUTHLIB_RELAX_TOKEN_SCOPE=1 #optional
    volumes:
      - /mnt/dataPool0/artifactoryData/:/var/opt/jfrog/artifactory
    restart: unless-stopped
    logging:
      driver: json-file
      options:
        max-size: 10m
        max-file=5
    image: releases-docker.jfrog.io/jfrog/artifactory-oss:latest
