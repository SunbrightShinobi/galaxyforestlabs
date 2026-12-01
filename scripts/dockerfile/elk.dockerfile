---
services:
  gitlab:
    container_name: elk
    network: galaxyforestlabs
    network_ip: 10.0.10.27
    restart: on-failure:5
    volumes:
      - /mnt/dataPool0/dockerData/elk:/var/lib/elasticsearch
    restart: unless-stopped
    logging:
      driver: json-file
      options:
        max-size: 10m
        max-file=5
    image: docker.io/sebp/elk:latest
