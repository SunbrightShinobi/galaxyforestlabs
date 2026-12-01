---
services:
  pms-docker:
    name: plex-server
    network_name: galaxyforestlabs
    network_ip: 10.0.10.23
    restart: on-failure:5
    volumes:
      - '/mnt/dataPool0/plexdata/:"/config/Library/Application Support/Plex Media Server"'
      - '/mnt/mediaPool0/media/:/media'
    environment:
      -e TZ=America/New_York
      -e ADVERTISE_IP="http://10.0.10.23:32400/"
      -h plex
      -e PLEX_CLAIM="claim-qifGgmBGFUuNm9YDN5x4"
      -e PLEX_UID=972
      -e PLEX_GID=972
      -e CHANGE_CONFIG_DIR_OWNERSHIP=false
    logging:
      driver: json-file
      options:
        max-size: 10m
    image: plexinc/pms-docker
