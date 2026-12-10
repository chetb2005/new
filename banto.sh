sudo apt-get install -y iptables python3-systemd fail2ban
echo "
[sshd]

backend = systemd
enabled = true
port = 22
filter = sshd
maxentry = 3
bantime = 3600
#windows during which retries are counted
findtime=600 " > /etc/fail2ban/jail.local

sudo systemctl restart fail2ban
sudo systemctl status fail2ban

sudo fail2ban-client status
sudo fail2ban-client status sshd

watch ls
watch sudo fail2ban-client stauts sshd 
sudo iptables -L
