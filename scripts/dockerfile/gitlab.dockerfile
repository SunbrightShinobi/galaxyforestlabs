---
services:
  gitlab:
    container_name: gitlab
    network: galaxyforestlabs
    network_ip: 10.0.10.21
    restart: on-failure:5
    environment:
      - PUID=972
      - PGID=1005
      - TZ=TZ=America/New_York
      - DOCKER_MODS=linuxserver/mods:universal-calibre
      - OAUTHLIB_RELAX_TOKEN_SCOPE=1 #optional
    volumes:
      - /mnt/dataPool0/gitlabData/data/:/var/opt/gitlab
      - /mnt/dataPool0/gitlabData/logs/:/var/log/gitlab
      - /mnt/dataPool0/gitlabData/config/:/etc/gitlab
    restart: unless-stopped
    logging:
      driver: json-file
      options:
        max-size: 10m
        max-file=5
        shm-size 256m
    image: gitlab/gitlab-ce:18.8.4-ce.0
