sudo apt install firewalld

sudo firewall-cmd --permanent --zone=public --set-target=DROP

# Allow our ssh port and block the default port 22 (remove if using the ssh wireguard configuration)
sudo firewall-cmd --permanent --zone=public --add-port=11781/tcp
sudo firewall-cmd --permanent --remove-service=ssh

sudo firewall-cmd --permanent --zone=public --add-port=11781/udp

# Minecraft
sudo firewall-cmd --permanent --zone=public --add-port=25565
