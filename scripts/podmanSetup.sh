podman network create \
--driver macvlan \
--subnet 10.0.10.0/24 \
--gateway 10.0.10.1 \
-o parent=bond0 \
galaxyforestlabs

podman pull linuxserver/calibre-web:latest
podman pull wiserain/flexget:latest
podman pull haugene/transmission-openvpn:latest
podman pull plexinc/pms-docker:latest
podman pull openspeedtest/latest:latest

podman container stop \
calibre-web \
rssdownloader \
rssdownloader-flexget \
plex-server \
openspeedtest

podman container rm \
calibre-web \
rssdownloader \
rssdownloader-flexget \
plex-server \
openspeedtest

podman run --name plex-server --detach \
#--network galaxyforestlabs \
#--ip 10.0.10.23 \
-e TZ=America/New_York \
#-e ADVERTISE_IP="http://10.0.10.23:32400/" \
-h plex \
-e PLEX_CLAIM="claim-qifGgmBGFUuNm9YDN5x4" \
-e PLEX_UID=972 \
-e PLEX_GID=972 \
-e CHANGE_CONFIG_DIR_OWNERSHIP=false \
#-v /mnt/dataPool0/plexdata/:"/config/Library/Application Support/Plex Media Server" \
#-v /mnt/mediaPool0/media/:/media \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
plexinc/pms-docker

podman run --name calibre-web --detach \
#--network galaxyforestlabs \
#--ip 10.0.10.24 \
#-v /mnt/dataPool0/dockerData/calibre-web/:/config \
#-v /mnt/dataPool0/books/:/books \
-e USE_CONFIG_DIR=true \
-e PUID=972 \
-e PGID=1005 \
-e TZ=America/New_York \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
linuxserver/calibre-web:latest

podman run --name rssdownloader --detach \
--cap-add=NET_ADMIN \
-e CREATE_TUN_DEVICE=true \
-e OPENVPN_PROVIDER=TORGUARD \
-e OPENVPN_CONFIG=USA-DALLAS \
-e OPENVPN_USERNAME=sunbrightshinobi \
-e OPENVPN_PASSWORD='Joshgryff1980!' \
-e OPENVPN_OPTS='--mute-replay-warnings' \
-e WEBPROXY_ENABLED=false \
-e ENABLE_UFW=true \
-e UFW_ALLOW_GW_NET=true \
-e DROP_DEFAULT_ROUTE=true \
-e PUID=921 \
-e PGID=1005 \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
haugene/transmission-openvpn:latest

#--network galaxyforestlabs \
#--ip 10.0.10.25 \
#-v /mnt/dataPool0/dockerData/rssDownloader/:/data \
#-v /mnt/mediaPool0/media/:/media \
#-v /etc/localtime:/etc/localtime:ro \
#-e LOCAL_NETWORK=10.0.0.0/16 \

podman container stop \
gitlab \
kroki \
kroki-blockdiag\
kroki-mermaid \
kroki-bpmn \
kroki-excalidraw \
kroki-diagramsnet \
artifactory \
elk \
openspeedtest

podman container rm \
gitlab \
kroki \
kroki-blockdiag \
kroki-mermaid \
kroki-bpmn \
kroki-excalidraw \
kroki-diagramsnet \
artifactory \
elk \
openspeedtest

podman pull releases-docker.jfrog.io/jfrog/artifactory-oss:latest
podman pull docker.io/sebp/elk:latest
podman pull docker.io/yuzutech/kroki:latest
podman pull docker.io/yuzutech/kroki-mermaid:latest
podman pull docker.io/yuzutech/kroki-bpmn:latest
podman pull docker.io/yuzutech/kroki-excalidraw:latest
podman pull docker.io/yuzutech/kroki-diagramsnet:latest
podman pull docker.io/openspeedtest/latest:latest
podman pull docker.io/napalmzrpi/speedtest:latest
podman pull gitlab/gitlab-ce:18.8.4-ce.0

podman network create \
--driver macvlan \
--subnet 192.168.1.0/24 \
--gateway 192.168.1.1 \
galaxyforestlabs

podman run --name plex-server --detach \
--network galaxyforestlabs \
--ip 192.168.1.23 \
-e TZ=America/New_York \
-h plex \
-e ADVERTISE_IP="http://192.168.1.23:32400/" \
-e PLEX_CLAIM="claim-qifGgmBGFUuNm9YDN5x4" \
-e CHANGE_CONFIG_DIR_OWNERSHIP=false \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
plexinc/pms-docker

podman run --name calibre-web --detach \
--network galaxyforestlabs \
-e TZ=America/New_York \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
linuxserver/calibre-web:latest

podman run --name rssdownloader --detach \
--cap-add=NET_ADMIN \
--device /dev/net/tun \
--cap-add=NET_ADMIN \
-e CREATE_TUN_DEVICE=true \
-e OPENVPN_PROVIDER=TORGUARD \
-e OPENVPN_CONFIG=USA-DALLAS \
-e OPENVPN_USERNAME=sunbrightshinobi \
-e OPENVPN_PASSWORD='Joshgryff1980!' \
-e OPENVPN_OPTS='--mute-replay-warnings' \
-e WEBPROXY_ENABLED=false \
-e ENABLE_UFW=true \
-e UFW_ALLOW_GW_NET=true \
-e DROP_DEFAULT_ROUTE=true \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
-p 9091:9091 \
haugene/transmission-openvpn:latest

podman run --name rssdownloader-flexget --detach \
--network galaxyforestlabs \
--ip 192.168.1.26 \
-e FG_WEBUI_PASSWD='flexgetAdmin2021!' \
-e FG_LOG_LEVEL=info \
-e TZ=America/New_York \
--log-driver json-file \
--log-opt max-size=10m \
--restart unless-stopped \
wiserain/flexget:latest

podman run --name kroki --detach \
--publish 8001:8000 \
--log-opt max-size=10m \
--log-opt max-file=5 \
--restart unless-stopped \
docker.io/yuzutech/kroki:latest

podman run --name kroki-mermaid --detach \
--log-opt max-size=10m \
--log-opt max-file=5 \
--restart unless-stopped \
docker.io/yuzutech/kroki-mermaid:latest

podman run --name kroki-bpmn --detach \
--log-opt max-size=10m \
--log-opt max-file=5 \
--restart unless-stopped \
docker.io/yuzutech/kroki-bpmn:latest

podman run --name kroki-excalidraw --detach \
--log-opt max-size=10m \
--log-opt max-file=5 \
--restart unless-stopped \
docker.io/yuzutech/kroki-excalidraw:latest

podman run --name kroki-diagramsnet --detach \
--log-opt max-size=10m \
--log-opt max-file=5 \
--restart unless-stopped \
docker.io/yuzutech/kroki-diagramsnet:latest
