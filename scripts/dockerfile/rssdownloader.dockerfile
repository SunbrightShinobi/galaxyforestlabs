---
services:
  transmission-openvpn:
    name: rssdownloader
    network_name: galaxyforestlabs
    network_ip: 10.0.10.25
    restart: on-failure:5
    cap_add:
      - NET_ADMIN
    volumes:
      - '/mnt/dataPool0/dockerData/rssDownloader/:/data'
      - '/mnt/mediaPool0/media/:/media'
    environment:
      - OPENVPN_PROVIDER=TORGUARD
      - OPENVPN_CONFIG=USA-DALLAS
      - OPENVPN_USERNAME=sunbrightshinobi
      - OPENVPN_PASSWORD=Joshgryff1980!
      - LOCAL_NETWORK=10.0.0.0/16
    logging:
      driver: json-file
      options:
        max-size: 10m
    image: haugene/transmission-openvpn
