# NOTE: This documentation is currently under construction !!!

# Prerequisites

- Raspberry Pi Zero W running the latest version of PGSparkLite (https://github.com/richtamblyn/PGSparkLite)

# Add dependencies for footswitches, LEDs and OLED display

```sudo apt install -y python3-dev
sudo apt install -y python-smbus i2c-tools
sudo apt install -y python3-pil
sudo apt install -y python3-rpi.gpio
```

# Install PGSparkLite-Pedal

- Execute the following commands to download the latest version of PGSparkLite-Pedal to `/home/pi/PGSparkLite-Pedal`;

```
cd ~
git clone https://github.com/richtamblyn/PGSparkLite-Pedal.git
```

- Install the application dependencies by executing the following commands;

```
cd PGSparkLite-Pedal
sudo pip3 install -r requirements.txt
```

## Setup the PGSparkLite-Pedal client

- Execute the following command to create a configuration file (You may or may not need to edit this later to change GPIO assignments or OLED screen resolution);

```
cp config_example.py config.py
```

- Execute the following commands to allow the PGSparkLite-Pedal startup script to run;

```
sudo chmod +x pgsparklite-pedal.sh
```

- Enter the following command, it will open the rc.local startup script in the nano text editor;

```
sudo nano /etc/rc.local
```

- Paste the following text below the `/home/pi/PGSparkLite/pgsparklite.sh &` line

```
/home/pi/PGSparkLite-Pedal/pgsparklite-pedal.sh &
```

- Press `Ctrl+O`, then press Enter to save the changes
- Press `Ctrl+X` to exit the nano text editor
