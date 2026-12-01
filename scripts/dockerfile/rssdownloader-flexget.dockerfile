---
services:
  flexget:
    container_name: rssdownloader-flexget
    network_name: galaxyforestlabs
    network_ip: 10.0.10.26
    restart: on-failure:5
    volumes:
      - /mnt/dataPool0/dockerData/rssDownloader-flexget/data:/data
      - /mnt/dataPool0/dockerData/rssDownloader-flexget/config:/config
      - /mnt/mediaPool0/media/:/media
    environment:
      - PUID=921
      - PGID=921
      - TZ=America/New_York
      - FG_WEBUI_PASSWD=flexgetAdmin2021!
    logging:
      driver: json-file
      options:
        max-size: 10m
    image: wiserain/flexget:lat
