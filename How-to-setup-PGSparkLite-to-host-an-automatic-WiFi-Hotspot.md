Big thanks to Marcus Quabach for this guide and https://raspberryconnect.com for the original script.

# Overview

To use the [PGSparkLite web interface](https://github.com/richtamblyn/PGSparkLite) of the pedal without an existing WiFi connection follow the instructions below. Once configured PGSparkLite will connect to a known WiFi router or generate a Hotspot Access Point if no network is found. You can then use a mobile device web browser or SSH to the PGSparkLite Pi on the move.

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

The hostapd hotspot client and dnsmasq lightweight DNS server must be installed.

```
sudo apt install hostapd dnsmasq -y
```

The installers will have setup the services so they run automatically when PGSparkLite is started. For this setup they only need to be started if the home router is not found. We must disable the automatic startup using the following commands;

```
sudo systemctl unmask hostapd
sudo systemctl disable hostapd
sudo systemctl disable dnsmasq
```

# Hotspot Configuration

Now the hotspot configuration file can be setup. This contains the name of the WiFi network identifier you will need to connect to (SSID) and the password. Execute the following command to create a hostapd configuration file;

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

DNSMasq needs to be configured to allow the Raspberry Pi to act as a router and issue IP addresses. Open the `dnsmasq.conf` file using the following command;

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

# Configure DHCPCD

DHCPCD is the software that manages the network setup. The next step is to stop dhcpcd from starting the WiFi network so the AutoHotSpot script can take control.

- Open dhcpcd with the following command;

```
sudo nano /etc/dhcpcd.conf
```

- At the bottom of the file enter the following line;

```
nohook wpa_supplicant
```

- Now save the file by pressing `CTRL+O` and `CTRL+X` to exit.

# Create the AutoHotSpot Service

Next we have to create a service which will run the AutoHotSpot script when the Raspberry Pi starts up.

- Create a new file with the following command;

```
sudo nano /etc/systemd/system/autohotspot.service
```

- Paste in the following text;

```
[Unit]
Description=Automatically generates an internet Hotspot when a valid ssid is not
in range
After=multi-user.target
[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/usr/bin/autohotspot
[Install]
WantedBy=multi-user.target
```

- Press `CTRL+O` to save and `CTRL+X` to exit.
- To enable the service, execute the following command;

```
sudo systemctl enable autohotspot.service
```

# Create the AutoHotSpot script

This is the main script that will manage your WiFi connections. 

It will search for any WiFi connections that are setup on your Raspberry Pi by using the details found in `/etc/wpa_supplicant/wpa_supplicant.conf`.

If no WiFi signal is found for a known SSID then the script will shutdown the WiFi network and create a Hotspot. This allows you to connect to the Raspberry Pi from a WiFi device using a web browser or via SSH.

- Create a new file with the following command;

```
sudo nano /usr/bin/autohotspot
```

- Add the following content;

```
#!/bin/bash
#version 0.961-N/HS

#You may share this script on the condition a reference to RaspberryConnect.com 
#must be included in copies or derivatives of this script. 

#A script to switch between a wifi network and a non internet routed Hotspot
#Works at startup or with a seperate timer or manually without a reboot
#Other setup required find out more at
#http://www.raspberryconnect.com

wifidev="wlan0" #device name to use. Default is wlan0.
#use the command: iw dev ,to see wifi interface name 

IFSdef=$IFS
cnt=0
#These four lines capture the wifi networks the RPi is setup to use
wpassid=$(awk '/ssid="/{ print $0 }' /etc/wpa_supplicant/wpa_supplicant.conf | awk -F'ssid=' '{ print $2 }' | sed 's/\r//g'| awk 'BEGIN{ORS=","} {print}' | sed 's/\"/''/g' | sed 's/,$//')
IFS=","
ssids=($wpassid)
IFS=$IFSdef #reset back to defaults


#Note:If you only want to check for certain SSIDs
#Remove the # in in front of ssids=('mySSID1'.... below and put a # infront of all four lines above
# separated by a space, eg ('mySSID1' 'mySSID2')
#ssids=('mySSID1' 'mySSID2' 'mySSID3')

#Enter the Routers Mac Addresses for hidden SSIDs, seperated by spaces ie 
#( '11:22:33:44:55:66' 'aa:bb:cc:dd:ee:ff' ) 
mac=()

ssidsmac=("${ssids[@]}" "${mac[@]}") #combines ssid and MAC for checking

createAdHocNetwork()
{
    echo "Creating Hotspot"
    ip link set dev "$wifidev" down
    ip a add 10.0.0.5/24 brd + dev "$wifidev"
    ip link set dev "$wifidev" up
    dhcpcd -k "$wifidev" >/dev/null 2>&1
    systemctl start dnsmasq
    systemctl start hostapd
}

KillHotspot()
{
    echo "Shutting Down Hotspot"
    ip link set dev "$wifidev" down
    systemctl stop hostapd
    systemctl stop dnsmasq
    ip addr flush dev "$wifidev"
    ip link set dev "$wifidev" up
    dhcpcd  -n "$wifidev" >/dev/null 2>&1
}

ChkWifiUp()
{
	echo "Checking WiFi connection ok"
        sleep 20 #give time for connection to be completed to router
	if ! wpa_cli -i "$wifidev" status | grep 'ip_address' >/dev/null 2>&1
        then #Failed to connect to wifi (check your wifi settings, password etc)
	       echo 'Wifi failed to connect, falling back to Hotspot.'
               wpa_cli terminate "$wifidev" >/dev/null 2>&1
	       createAdHocNetwork
	fi
}


chksys()
{
    #After some system updates hostapd gets masked using Raspbian Buster, and above. This checks and fixes  
    #the issue and also checks dnsmasq is ok so the hotspot can be generated.
    #Check Hostapd is unmasked and disabled
    if systemctl -all list-unit-files hostapd.service | grep "hostapd.service masked" >/dev/null 2>&1 ;then
	systemctl unmask hostapd.service >/dev/null 2>&1
    fi
    if systemctl -all list-unit-files hostapd.service | grep "hostapd.service enabled" >/dev/null 2>&1 ;then
	systemctl disable hostapd.service >/dev/null 2>&1
	systemctl stop hostapd >/dev/null 2>&1
    fi
    #Check dnsmasq is disabled
    if systemctl -all list-unit-files dnsmasq.service | grep "dnsmasq.service masked" >/dev/null 2>&1 ;then
	systemctl unmask dnsmasq >/dev/null 2>&1
    fi
    if systemctl -all list-unit-files dnsmasq.service | grep "dnsmasq.service enabled" >/dev/null 2>&1 ;then
	systemctl disable dnsmasq >/dev/null 2>&1
	systemctl stop dnsmasq >/dev/null 2>&1
    fi
}


FindSSID()
{
#Check to see what SSID's and MAC addresses are in range
ssidChk=('NoSSid')
i=0; j=0
until [ $i -eq 1 ] #wait for wifi if busy, usb wifi is slower.
do
        ssidreply=$((iw dev "$wifidev" scan ap-force | egrep "^BSS|SSID:") 2>&1) >/dev/null 2>&1 
        #echo "SSid's in range: " $ssidreply
	printf '%s\n' "${ssidreply[@]}"
        echo "Device Available Check try " $j
        if (($j >= 10)); then #if busy 10 times goto hotspot
                 echo "Device busy or unavailable 10 times, going to Hotspot"
                 ssidreply=""
                 i=1
	elif echo "$ssidreply" | grep "No such device (-19)" >/dev/null 2>&1; then
                echo "No Device Reported, try " $j
		NoDevice
        elif echo "$ssidreply" | grep "Network is down (-100)" >/dev/null 2>&1 ; then
                echo "Network Not available, trying again" $j
                j=$((j + 1))
                sleep 2
	elif echo "$ssidreply" | grep "Read-only file system (-30)" >/dev/null 2>&1 ; then
		echo "Temporary Read only file system, trying again"
		j=$((j + 1))
		sleep 2
	elif echo "$ssidreply" | grep "Invalid exchange (-52)" >/dev/null 2>&1 ; then
		echo "Temporary unavailable, trying again"
		j=$((j + 1))
		sleep 2
	elif echo "$ssidreply" | grep -v "resource busy (-16)"  >/dev/null 2>&1 ; then
               echo "Device Available, checking SSid Results"
		i=1
	else #see if device not busy in 2 seconds
                echo "Device unavailable checking again, try " $j
		j=$((j + 1))
		sleep 2
	fi
done

for ssid in "${ssidsmac[@]}"
do
     if (echo "$ssidreply" | grep -F -- "$ssid") >/dev/null 2>&1
     then
	      #Valid SSid found, passing to script
              echo "Valid SSID Detected, assesing Wifi status"
              ssidChk=$ssid
              return 0
      else
	      #No Network found, NoSSid issued"
              echo "No SSid found, assessing WiFi status"
              ssidChk='NoSSid'
     fi
done
}

NoDevice()
{
	#if no wifi device,ie usb wifi removed, activate wifi so when it is
	#reconnected wifi to a router will be available
	echo "No wifi device connected"
	wpa_supplicant -B -i "$wifidev" -c /etc/wpa_supplicant/wpa_supplicant.conf >/dev/null 2>&1
	exit 1
}

chksys
FindSSID

#Create Hotspot or connect to valid wifi networks
if [ "$ssidChk" != "NoSSid" ] 
then
       if systemctl status hostapd | grep "(running)" >/dev/null 2>&1
       then #hotspot running and ssid in range
              KillHotspot
              echo "Hotspot Deactivated, Bringing Wifi Up"
              wpa_supplicant -B -i "$wifidev" -c /etc/wpa_supplicant/wpa_supplicant.conf >/dev/null 2>&1
              ChkWifiUp
       elif { wpa_cli -i "$wifidev" status | grep 'ip_address'; } >/dev/null 2>&1
       then #Already connected
              echo "Wifi already connected to a network"
       else #ssid exists and no hotspot running connect to wifi network
              echo "Connecting to the WiFi Network"
              wpa_supplicant -B -i "$wifidev" -c /etc/wpa_supplicant/wpa_supplicant.conf >/dev/null 2>&1
              ChkWifiUp
       fi
else #ssid or MAC address not in range
       if systemctl status hostapd | grep "(running)" >/dev/null 2>&1
       then
              echo "Hostspot already active"
       elif { wpa_cli status | grep "$wifidev"; } >/dev/null 2>&1
       then
              echo "Cleaning wifi files and Activating Hotspot"
              wpa_cli terminate >/dev/null 2>&1
              ip addr flush "$wifidev"
              ip link set dev "$wifidev" down
              rm -r /var/run/wpa_supplicant >/dev/null 2>&1
              createAdHocNetwork
       else #"No SSID, activating Hotspot"
              createAdHocNetwork
       fi
fi
```

- Press `CTRL+O` to save and the `CTRL+X` to exit
- Make the AutoHotSpot script executable by entering the following command;

```
sudo chmod +x /usr/bin/autohotspot
```

That's it, you are ready to go. Thanks to Willem Me and Tino for their contributions to the development of this script.