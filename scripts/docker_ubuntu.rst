**Prerequisites**

    *   FreeNAS 11.3.x installed and configured
    *   Configured datasets
    
#.  Create new *Ubuntu Server* Virtual Machine on *Skyloft* FreeNAS Server

    #.  :guilabel:`Virtual Machines`
    #.  :guilabel:`ADD`

        **Operating System**

        *   Guest Operation System: :guilabel:`Linux`
        *   Name: :kbd:`dockervm`
        *   Description: *Leave Blank*
        *   System clock: :guilabel:`UTC`
        *   Boot Method: :guilabel:`UEFI`
        *   Start on Boot :guilabel:`Checked`
        *   Enable VNC :guilabel:`Checked`
        *   Delay VM Boot Until NVC Connects :guilabel:`Unchecked`
        *   Bind: :guilabel:`0.0.0.0`

    #.  :guilabel:`Next`

        **CPU and Memory**

        *   Virtual CPUs: :kbd:`4`
        *   Memory Size: :kbd:`8 GiB`

    #.  :guilabel:`Next`

        **Disks**

        *   :guilabel:`Create new disk image`
        *   Select Disk Type: :guilabel:`AHCI`
        *   Zvol Location: :guilabel:`local_vms` (Dataset)
        *   Size: :kbd:`120 Gib`

    #.  :guilabel:`Next`

        **Network Interface**

        *   Adaptor Type: :guilabel:`Intel e82545 (e1000)`
        *   Mac Address: *Leave Default*
        *   Attach NIC: :guilabel:`ix0`

    #.  :guilabel:`Next`

        **Installation Media**

        *   :guilabel:`Browse` to and select :file:`/mnt/diskpool0/labdata/!JoshJohnsonNGC/ISOs/Linux/Ubuntu/ubuntu-19.10-live-server-amd64.iso`

    #.  :guilabel:`Next`

        **Confirm Options** 
    
        #.  :guilabel:`SUBMIT`
        #.  Verify Virtual Machine is created and listed under **Virtual Machines** on FreeNAS menu
        #.  Verify Virtual Machine has Autostart :guilabel:`Checked`
        #.  Verify Virtual Machine has State :guilabel:`Off`

#.  Deploy *Ubuntu Server* in Virtual Machine

    #.  :guilabel:`>` Virtual Machine menu
    #.  :guilabel:`START`
    #.  Once Virtual Machine is started, :guilabel:`VNC` to open a new web brower tab with bhyve console to vm
    #.  Installation of *Ubuntu Server*

        #.  :menuselection:`English`
        #.  If prompted, :menuselection:`Update to the new installer`
        #.  Verify or Select Layout: :menuselection:`[ English (US) ]`
        #.  Verify or Select Variant: :menuselection:`[ English (US) ]`
        #.  :menuselection:`Done`
        #.  Use :kbd:`Arrow Keys` to select :menuselection:`[ enp0s4 eth - ] --> Edit IPv4`

            #.  IPv4 Method: :menuselection:`Manual`

                *   Subnet: :kbd:`10.1.10.0/24`
                *   Address: :kbd:`10.1.10.20`
                *   Gateway: :kbd:`10.1.10.1`
                *   Name servers: :kbd:`208.67.222.222,208.67.220.220`
                *   Search domains: :kbd:`galaxyforestlabs.local`

            #.  :menuselection:`Save`
            #.  :menuselection:`Done`

        #.  Leave blank :menuselection:`Done`
        #.  Leave at defaults :menuselection:`Done`
        #.  :menuselection:`Use an entire disk`
        #.  :menuselection:`Done`
        #.  :menuselection:`Done`
        #.  :menuselection:`Continue`
        #.  Fill in the following information:

            *   Your Name: :kbd:`Josh Johnson`
            *   Your server's name: :kbd:`dockervm`
            *   Pick a username: :kbd:`joshjohnson`
            *   Choose a password: :kbd:`<password>`
            *   Confirm your password: :kbd:`<password>`

        #.  :menuselection:`Done`
        #.  Using :kbd:`Arrow keys and spacebar` check :menuselection:`Install OpenSHH server`
        #.  :menuselection:`Done`
        #.  Skip selecting any packages :menuselection:`Done`
        #.  Wait for security updates to finish installation then :menuselection:`Reboot`
        #.  When prompted to remove installation media, :kbd:`Enter`

            .. important::

                The normal reboot after deleting the CDROM doesn't actually remove it from system in byhve and so after deleting the CDROM device you must manually shutoff and then power-up virtual machine cold for it to boot from hard drive.

        #.  Let virtual machine reboot back to language selection menu of installer
        #.  :guilabel:`Virtual Machines`
        #.  :guilabel:`>` Virtual Machine menu
        #.  :guilabel:`POWER OFF` to shutdown Virtual Machine
        #.  :guilabel:`Devices`
        #.  On Right-Hand side of :guilabel:`CDROM` the :guilabel:`Three Vertical Dots --> Delete --> DELETE DEVICE`
        #.  :guilabel:`Virtual Machines`
        #.  :guilabel:`>` Virtual Machine menu
        #.  :guilabel:`START` to power on Virtual Machine
    
    #.  Once Virtual Machine is started, :guilabel:`VNC` to open a new web browser tab with bhyve console to vm
    #.  Wait for Ubuntu to finish installation and setup of OpenBSD SSH Server via Cloud-init setup. This will be indicated by ``[ OK ] Reached target Cloud-init target.`` message on shell
    #.  Close byhve window
    #.  Login with created username and password

#.  Establish an SSH session to virtual machine as the user your created
#.  Create users for containers and shared storage access

    .. code-block:: shell

        sudo useradd plex -u 972
        sudo useradd transmission -u 921 -g mediausers
        sudo groupadd plex -g 972
        sudo groupadd mediausers -g 1005
        sudo usermod -a -G mediausers plex
        sudo usermod -a -G mediausers joshjohnson
        sudo usermod -a -G mediausers transmission

#.  Setup and mount USB drive for containers

    .. code-block:: shell

        sudo mkdir /media/usbhdd
        sudo chgrp mediausers usbhdd
        cd usbhdd/
        sudo mount /dev/sdb1 /media/usbhdd
        cd /media/usbhdd/
        sudo chgrp mediausers labdata
        sudo chgrp mediausers software

        sudo blkid
        sudo nano /etc/fstab
        UUID=14D82C19D82BF81E /data    auto nosuid,nodev,nofail,x-gvfs-show 0 0

#.  Configure SAMBA/CIFS shares

    .. code-block:: shell

        apt-get install samba -y
        sudo apt-get install samba -y
        sudo nano /etc/samba/smb.conf
        sudo ufw allow 445
        sudo ufw allow 135
        sudo ufw allow 136
        sudo ufw allow 137
        sudo service smbd restart
        sudo smbpasswd -a joshjohnson

#.  Uninstall current Docker (If installed) and install prerequisites by running the code blocks below:

    *   Enter the *user password* when prompted for sudo password (Only need to do first time if no breaks are taken between commands)
    *   :kbd:`Y` when prompted if you want to continue with installation

    .. code-block:: shell

        sudo apt-get remove \
            docker \
            docker-engine \
            docker.io \
            containerd \
            runc

    .. code-block:: shell

        sudo apt-get update

    .. code-block:: shell

        sudo apt-get install \
            apt-transport-https \
            ca-certificates \
            curl \
            gnupg-agent \
            software-properties-common

#.  Install Docker GPG Key

    .. code-block:: shell

        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
        sudo apt-key fingerprint 0EBFCD88

    Verify that Docker GPG key is displayed in output by verifying last 8 characters

#.  Add Docker Repository

    .. code-block:: shell

        sudo add-apt-repository \
            "deb [arch=amd64] https://download.docker.com/linux/ubuntu \
            $(lsb_release -cs) \
            stable"

#.  Install latest Docker and Reboot

    .. code-block:: shell

        sudo apt-get update

    .. code-block:: shell

        sudo apt-get install \
            docker-ce \
            docker-ce-cli \
            containerd.io

    .. code-block:: shell

        sudo apt-get update

    .. code-block:: shell

        sudo apt-get upgrade

    .. code-block:: shell

        sudo reboot

#.  Reestablish an SSH session to virtual machine as the user your created, giving time for VM to reboot
#.  Configure Docker to be run without sudo by current user

    .. code-block:: shell

        sudo usermod -aG docker $USER

    .. code-block:: shell

        sudo systemctl enable docker
        sudo reboot

#.  Reestablish an SSH session to virtual machine as the user your created, giving time for VM to reboot
#.  Verify Docker can be ran without sudo by current user

    .. code-block:: shell

        docker run hello-world

#.  Login to Docker Container Repository

    .. note::

        You will receive the following warning, if you do not have a credential manager:

        WARNING! Your password will be stored unencrypted in /home/joshjohnson/.docker/config.json.
        Configure a credential helper to remove this warning. See
        https://docs.docker.com/engine/reference/commandline/login/#credentials-store

    #.  :samp:`docker login docker.io`
    #.  Enter Username for http://hub.docker.com when prompted
    #.  Enter Password for previous Username for http://hub.docker.com when prompted
    #.  Verify you get *Login Succeeded*

#.  **RSS Downloader**

    #.  Create NFS Volume(s) for *RSS Downloader* Container(s)

        .. code-block:: shell

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/rssDownloader \
                rssDownloader
            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/mpool0/media \
                media

    #.  Create and start in detached mode *RSS Downloader* Container(s)

        .. code-block:: shell

            docker run --name rssdownloader --detach \
                --cap-add=NET_ADMIN \
                -v rssDownloader:/data \
                -v media:/media \
                -v /etc/localtime:/etc/localtime:ro \
                -e CREATE_TUN_DEVICE=true \
                -e OPENVPN_PROVIDER=TORGUARD \
                -e OPENVPN_CONFIG=USA-NEW.YORK \
				-e OPENVPN_USERNAME=binarylandscapes \
				-e OPENVPN_PASSWORD='pTcF*bjo#oGb52' \
                -e OPENVPN_OPTS=--mute-replay-warnings \
                -e WEBPROXY_ENABLED=false \
                -e LOCAL_NETWORK=10.1.10.0/24 \
                -e ENABLE_UFW=true \
                -e UFW_ALLOW_GW_NET=true \
                -e DROP_DEFAULT_ROUTE=true \
                -e PUID=921 \
                -e PGID=1005 \
                --log-driver json-file \
                --log-opt max-size=10m \
                -p 9091:9091 \
				--restart unless-stopped \
                haugene/transmission-openvpn:latest

    #.  Create and start in detached mode *Flexget* Container(s)

        .. code-block:: shell

            docker run --name rssdownloader-flexget --detach \
                -v rssDownloader:/data \
                -v rssDownloader:/config \
                -v media:/media \
                -e FG_WEBUI_PASSWD='bl!zz@rdBOXER1980' \
                -e FG_LOG_LEVEL=info \
                -e PUID=1002 \
                -e PGID=1005 \
                -e TZ=America/New_York \
                -p 3539:3539 \
				--restart unless-stopped \
                wiserain/flexget:latest

#.  **Calibre or COPS Server**

    #.  Create NFS Volume(s) for *Calibre/COPS* Container(s)

        .. code-block:: shell

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/cops \
                copsData

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/mpool0/media/Books/Calibre \
                books

    #.  Create and start in detached mode *COPS* Container(s)

        .. code-block:: shell

            docker run --name cops --detach \
                -v copsData:/config \
                -v books:/books \
                -e PUID=8675309 \
                -e PGID=1005 \
                -e TZ=America/New_York \
                -p 12456:80 \
                --restart unless-stopped \
                linuxserver/cops:latest

#.  **Plex Server (Tool slow with media on NFS)**

    #.  Create NFS Volume(s) for *Plex Server* Container(s)

        .. code-block:: shell

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/plex \
                plexServerData

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/plex/transcode \
                plexServerTranscodeData

    #.  Create and start in detached mode *Plex Server* Container(s)

        .. code-block:: shell

            docker run --name plex-server --detach \
                -p 32400:32400/tcp \
                -p 3005:3005/tcp \
                -p 8324:8324/tcp \
                -p 32469:32469/tcp \
                -p 1900:1900/udp \
                -p 32410:32410/udp \
                -p 32412:32412/udp \
                -p 32413:32413/udp \
                -p 32414:32414/udp \
                -e TZ=America/New_York \
                -e ADVERTISE_IP="http://10.1.10.20:32400/" \
                -h plex \
                -e PLEX_CLAIM="<Get Claim key from http://www.plex.tv/claim" \
                -e PLEX_UID=972 \
                -e PLEX_GID=1005 \
                -e CHANGE_CONFIG_DIR_OWNERSHIP=false \
                -v plexServerData:"/config/Library/Application Support/Plex Media Server" \
                -v plexServerTranscodeData:/transcode \
                -v media:/media \
 				--restart unless-stopped \
               plexinc/pms-docker:plexpass

#.  **Atlassian Toolset**

    #.  Create NFS Volume(s) for *Atlassian Toolset* Container(s)

        .. code-block:: shell

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/atlassianTools/bitbucket \
                bitbucketData
            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/atlassianTools/confluence \
                confluenceData
            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/atlassianTools/crowd \
                crowdData
            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/atlassianTools/jira \
                jiraData
            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/atlassianTools/servicedesk \
                servicedeskData

#.  **Splunk**

    #.  Create NFS Volume(s) for *Splunk* Container(s)

        .. code-block:: shell

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/splunk \
                splunkData

    #.  Create and start in detached mode *Splunk* Container(s)

        .. code-block:: shell

            docker run --name splunk --detach \
                --volume splunkData:/opt/splunk/var \
                --publish 514:514 \
                --publish 8000:8000 \
                --publish 8088:8088 \
                -e 'SPLUNK_START_ARGS=--accept-license' \
                -e 'SPLUNK_PASSWORD=PasswdPasswd1234!@#$' \
				--restart unless-stopped \
                docker.io/splunk/splunk:latest

#.  **JFrog Artifactory**

    #.  Create NFS Volume(s) for *JFrog Artifactory* Container(s)

        .. code-block:: shell

            docker volume create --driver local \
                --opt type=nfs4 \
                --opt o=addr=10.1.10.5,rw \
                --opt device=:/mnt/diskpool0/dockerData/artifactory \
                artifactoryData

    #.  Create and start in detached mode *JFrog Artifactory* Container(s)

        .. code-block:: shell

            docker run --name artifactory --detach \
                --volume artifactoryData:/var/opt/jfrog/artifactory \
                --publish 8081:8081 \
                --publish 8082:8082 \
				--restart unless-stopped \
                docker.bintray.io/jfrog/artifactory-oss:latest

**APPENDIX**

docker pull linuxserver/calibre-web:latest
docker pull wiserain/flexget:latest
docker pull haugene/transmission-openvpn:latest
docker pull plexinc/pms-docker:latest

docker container stop calibre-web rssdownloader rssdownloader-flexget plex-server
docker container rm calibre-web rssdownloader rssdownloader-flexget plex-server

docker run --name calibre-web --detach \
-v /media/usbhdd/dockerData/calibre-web/:/config \
-v /media/usbhdd/media/Books/Calibre/:/books \
-e USE_CONFIG_DIR=true \
-e PUID=972 \
-e PGID=1005 \
-e TZ=America/New_York \
-p 12456:8083 \
--restart unless-stopped \
linuxserver/calibre-web:latest

docker run --name rssdownloader --detach \
--cap-add=NET_ADMIN \
-v /media/usbhdd/dockerData/rssDownloader/:/data \
-v /media/usbhdd/media/:/media \
-v /etc/localtime:/etc/localtime:ro \
-e CREATE_TUN_DEVICE=true \
-e OPENVPN_PROVIDER=TORGUARD \
-e OPENVPN_CONFIG=USA-DALLAS \
-e OPENVPN_USERNAME=binarylandscapes \
-e OPENVPN_PASSWORD='pTcF*bjo#oGb52' \
-e OPENVPN_OPTS='--mute-replay-warnings' \
-e WEBPROXY_ENABLED=false \
-e LOCAL_NETWORK=10.0.0.0/16 \
-e ENABLE_UFW=true \
-e UFW_ALLOW_GW_NET=true \
-e DROP_DEFAULT_ROUTE=true \
-e PUID=921 \
-e PGID=1005 \
--log-driver json-file \
--log-opt max-size=10m \
-p 9091:9091 \
--restart unless-stopped \
haugene/transmission-openvpn:latest

docker run --name rssdownloader-flexget --detach \
-v /media/usbhdd/dockerData/rssDownloader-flexget/data:/data \
-v /media/usbhdd/dockerData/rssDownloader-flexget/config:/config \
-v /media/usbhdd/media/:/media \
-e FG_WEBUI_PASSWD='flexgetAdmin2021!' \
-e FG_LOG_LEVEL=info \
-e PUID=921 \
-e PGID=1005 \
-e TZ=America/New_York \
-p 5050:5050 \
--restart unless-stopped \
wiserain/flexget:latest

docker run --name plex-server --detach \
-p 32400:32400/tcp \
-p 3005:3005/tcp \
-p 8324:8324/tcp \
-p 32469:32469/tcp \
-p 1900:1900/udp \
-p 32410:32410/udp \
-p 32412:32412/udp \
-p 32413:32413/udp \
-p 32414:32414/udp \
-e TZ=America/New_York \
-e ADVERTISE_IP="http://10.0.10.20:32400/" \
-h plex \
-e PLEX_CLAIM="claim-qifGgmBGFUuNm9YDN5x4" \
-e PLEX_UID=972 \
-e PLEX_GID=972 \
-e CHANGE_CONFIG_DIR_OWNERSHIP=false \
-v /media/usbhdd/plexdata/:"/config/Library/Application Support/Plex Media Server" \
-v /media/usbhdd/media/:/media \
--restart unless-stopped \
plexinc/pms-docker

docker exec -it <container name> /bin/bash
docker container start $(docker container ls -aq)
docker container stop $(docker container ps -aq)
docker image prune --all

