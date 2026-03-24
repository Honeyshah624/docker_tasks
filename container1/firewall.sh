#!/bin/sh

iptables -F

iptables -P OUTPUT DROP

iptables -A OUTPUT -d 172.20.0.3 -p icmp -j ACCEPT

iptables -A OUTPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

echo "Container1 firewall applied"