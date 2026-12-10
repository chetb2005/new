#!/bin/bash
sudo apt install openvpn
echo "
proto udp
port 1194
dev tun
auth none
cipher non
ifconfig 10.8.0.1 10.8.0.2
verb 3 " > /home/iacsd/server.conf

sudo openvpn --config /home/iacsd/server.conf
# IN windows just add one line at top  & reverse the ip addressin ifconfig
#remote <ipaddress-of-server>
#cmd-->openvpn --config client.config
