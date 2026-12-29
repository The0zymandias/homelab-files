### Setup server user
```
sudo useradd -r -m -d /var/opt/minecraft -s /usr/sbin/nologin minecraft
sudo mkdir /opt/minecraft
sudo chown -R minecraft /opt/minecraft
```

### Install Java 25
`sudo apt install openjdk-25-jre-headless`

### Get & Place the .Jar

Visit [https://fabricmc.net/use/server/](https://fabricmc.net/use/server/)

```
sudo -u minecraft curl -fL -o /opt/minecraft/fabric-server.jar "PASTE_LINK_HERE"
```

Then, take the .service file and stick it in /etc/systemd/system. Run this to set up the server software and files:

```
sudo -u minecraft sh -c 'cd /var/opt/minecraft && exec java -jar /opt/minecraft/fabric-server.jar nogui'
```

Then it will download some files, complain that you haven't agreed to the eula.txt. Agree to it (it is inside /var/opt/minecraft).

```
sudo systemctl daemon-reload
sudo systemctl enable --now minecraft
```
