Big thanks to Marcus Quabach for this guide and https://raspberryconnect.com for the original script.

# Overview

To use the [PGSparkLite web interface](https://github.com/richtamblyn/PGSparkLite) of the pedal without an existing WiFi connection follow the instructions below. Once configured PGSparkLite will connect to a known WiFi router or generate a Hotspot Access Point if no network is found. You can then use a mobile device web browser, SSH or VNC to the PGSparkLite Pi on the move.

## Aim

- When you are at home: On starting PGSparkLite or PGSparkLite Pedal it connects to your home routers WiFi.
- When you are away from home: On starting, if any known WiFi connection is not found it will generate a hotspot so a direct WiFi connection can be made to the PGSparkLite by a tablet, phone or laptop.

# Prerequisites

- SSH connection to Raspberry Pi hosting PGSparkLite
- Update Raspbian to latest packages

```
sudo apt-get update
sudo apt-get upgrade
```

# Check DNSMasq version

- Check the version of dnsmasq installed

```
dpkg -s dnsmasq
```

- If you see the following message then proceed to the next step;

```
dpkg-query: package 'dnsmasq' is not installed and no information is available
Use dpkg --info (= dpkg-deb --info) to examine archive files.
```

- If it reports a version lower than 2.77, execute the following command;

```
sudo apt-get purge dns-root-data
```

# Install hostapd

- The hostapd hotspot client and dnsmasq lightweight dns server must be installed.


