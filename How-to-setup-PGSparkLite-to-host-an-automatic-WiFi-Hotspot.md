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
sudo apt update
sudo apt upgrade
```

# Install hostapd and dnsmasq

- The hostapd hotspot client and dnsmasq lightweight DNS server must be installed.

```
sudo apt install hostapd dnsmasq -y
```

- The installers will have setup the services so they run automatically when PGSparkLite is started. For this setup they only need to be started if the home router is not found. We must disable the automatic startup using the following commands;

```
sudo systemctl unmask hostapd
sudo systemctl disable hostapd
sudo systemctl disable dnsmasq
```

# Hotspot Configuration

- Now the hotspot configuration file can be setup. This contains the name of the WiFi network identifier you will need to connect to (SSID) and the password. Execute the following command to create a hostapd configuration file;

```
sudo nano /etc/hostapd/hostapd.conf
```

- Add the following lines

```
#2.4GHz setup wifi 80211 b,g,n
interface=wlan0
driver=nl80211
ssid=PGSparkLite
hw_mode=g
channel=8
wmm_enabled=0
macaddr_acl=0
auth_algs=1
ignore_broadcast_ssid=0
wpa=2
wpa_passphrase=positivegrid
wpa_key_mgmt=WPA-PSK
wpa_pairwise=CCMP TKIP
rsn_pairwise=CCMP
#80211n - Change GB to your WiFi country code
country_code=GB
ieee80211n=1
ieee80211d=1
```
The `ssid` is the name of the WiFi network broadcast from the Raspberry Pi (set to `PGSparkLite` above, adjust to suit)
The `channel` can be set between 1 and 13. If you are having trouble connecting because of too many WiFi signals in your area then try another channel.
`wpa_passphrase` is the password you need to enter when you connect a device to the Raspberry Pi hotspot (set to `positivegrid` above, adjust to suit)
The `country_code` should be set to your country to comply with local RF laws. You may also experience connection issues if this is not correct. Your country code can be found in `/etc/wpa_supplicant/wpa_supplicant.conf` or in the Raspberry Pi Configuration tool under Localisation settings.

- Save the configuration file by pressing `CTRL+O` and `CTRL+X` to exit.

- Update the defaults file to use our new configuration file;

```
sudo nano /etc/default/hostapd
```

- Change `#DAEMON_CONF=""` to the following;

```
DAEMON_CONF="/etc/hostapd/hostapd.conf"
```
Remember to remove the `#` from the front of the line.

- To save the file press `CTRL+O` and `CTRL+X` to exit.

# DNSmasq configuration

- DNSMasq needs to be configured to allow the Raspberry Pi to act as a router and issue IP addresses. Open the `dnsmasq.conf` file using the following command;

```
sudo nano /etc/dnsmasq.conf
```

- Go to the bottom of the file and add the following lines;

```
#AutoHotspot Config
#stop DNSmasq from using resolv.conf
no-resolv
#Interface to use
interface=wlan0
bind-interfaces
dhcp-range=10.0.0.50,10.0.0.150,12h
```

- Save the file by pressing `CTRL+O` and `CTRL+X` to exit.
