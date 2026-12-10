sudo apt-get install -y iptables python3-systemd fail2ban
echo "
[sshd]

backend = systemd
enabled = true
port = 22
filter = sshd
maxretry = 3
bantime = 3600
#windows during which retries are counted
findtime=600 " > /etc/fail2ban/jail.local

sudo systemctl restart fail2ban
sudo systemctl status fail2ban

sudo fail2ban-client status
sudo fail2ban-client status sshd

watch ls
watch sudo fail2ban-client status sshd 
sudo iptables -L
#To UNban sudo fail2ban-client set sshd unbanip 192.168.1.100
#OR sudo iptables -L --list-number
#sudo iptables -D f2b-sshd 1(line-number 1 so one)
