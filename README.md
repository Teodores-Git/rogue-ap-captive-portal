# Rogue Access Point with Captive Portal

A penetration testing tool that creates a rogue Wi-Fi access point with a Facebook-themed captive portal for security awareness demonstrations and authorized red team engagements.

## ⚠️ Disclaimer

**For educational purposes and authorized security testing only.** This tool is intended for security researchers, penetration testers with written authorization, and educational demonstrations in controlled environments. Do not use against networks or devices you do not own or have explicit written permission to test. The author is not responsible for any misuse or damage.

## Features

- Creates a rogue Wi-Fi access point
- DNS sinkhole — all domains resolve to the captive portal
- HTTPS support with self-signed SSL certificate
- Facebook login page clone for credential harvesting demonstrations
- Logs credentials with timestamp, IP address, and user-agent
- iptables-based traffic redirection (HTTP + HTTPS)
- Blocks Google DNS to force captive portal detection
- Handles Android/iOS/Windows captive portal detection endpoints

## How It Works

Victim connects to rogue Wi-Fi → dnsmasq assigns IP via DHCP + acts as DNS sinkhole → Victim opens browser, searches anything → DNS resolves ALL domains to 10.0.0.1 → iptables redirects port 80 & 443 to nginx → nginx serves Facebook login page → Victim enters email + password → Credentials logged to credentials.txt → Victim redirected to real Facebook login page

## Requirements

Kali Linux, Wireless adapter with AP mode support, hostapd, dnsmasq, nginx, php-fpm, iptables

## Installation

```bash
git clone https://github.com/Teodores-Git/rogue-ap-captive-portal.git
cd rogue-ap-captive-portal
sudo apt update && sudo apt install nginx php-fpm dnsmasq hostapd -y
openssl req -x509 -newkey rsa:2048 -keyout portal.key -out portal.crt -days 365 -nodes -subj "/CN=*.facebook.com"
sudo cp nginx-captive.conf /etc/nginx/sites-available/captive
sudo ln -sf /etc/nginx/sites-available/captive /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl restart nginx
sudo systemctl restart php8.4-fpm
chmod +x start.sh stop.sh iptables.sh

