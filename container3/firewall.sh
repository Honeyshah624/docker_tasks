#!/bin/sh

iptables -F
iptables -P OUTPUT DROP

# Allow ping to container1
iptables -A OUTPUT -d 172.20.0.2 -p icmp -j ACCEPT

iptables -A OUTPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

echo "Container3 firewall applied"