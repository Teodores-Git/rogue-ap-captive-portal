#!/bin/bash
echo "[*] Stopping rogue AP..."

killall hostapd 2>/dev/null
killall dnsmasq 2>/dev/null

iptables --flush
iptables --table nat --flush
iptables --delete-chain
iptables --table nat --delete-chain

echo 0 > /proc/sys/net/ipv4/ip_forward

systemctl start NetworkManager

echo "[+] Cleaned up. NetworkManager restored."
