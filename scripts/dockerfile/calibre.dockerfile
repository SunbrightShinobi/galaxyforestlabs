---
services:
  calibre-web:
    container_name: calibre-web
    network: galaxyforestlabs
    network_ip: 10.0.10.24
    restart: on-failure:5
    environment:
      - PUID=972
      - PGID=1005
      - TZ=TZ=America/New_York
      - DOCKER_MODS=linuxserver/mods:universal-calibre
      - OAUTHLIB_RELAX_TOKEN_SCOPE=1 #optional
    volumes:
      - /mnt/dataPool0/dockerData/calibre-web/:/config
      - /mnt/dataPool0/books/:/books
    restart: unless-stopped
    logging:
      driver: json-file
      options:
        max-size: 10m
    image: lscr.io/linuxserver/calibre-web:latest
