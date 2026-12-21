### Setup server user
`sudo useradd -r -m -d /opt/minecraft -s /usr/sbin/nologin minecraft`

### Install Java 25
`sudo apt install openjdk-25-jre-headless`

### Get & Place the .Jar

Visit [https://fabricmc.net/use/server/](https://fabricmc.net/use/server/)

```cd /opt/minecraft
sudo -u minecraft curl -fL -o fabric-server.jar "PASTE_LINK_HERE"```
