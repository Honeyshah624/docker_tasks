#!/bin/sh

# Flush rules
iptables -F

# Default: block everything
iptables -P OUTPUT DROP

# Allow ping to container2
iptables -A OUTPUT -d 172.20.0.3 -p icmp -j ACCEPT

# Allow established connections
iptables -A OUTPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

echo "Container1 firewall applied"