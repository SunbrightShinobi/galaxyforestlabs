version: '3.3'
services:
    speedtest:
      network_name: galaxyforestlabs
      network_ip: 10.0.10.28
      restart: unless-stopped
      container_name: openspeedtest
      ports:
        - '3000:3000'
        - '3001:3001'
      image: openspeedtest/latest
