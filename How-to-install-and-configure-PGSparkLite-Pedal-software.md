# Prerequisites

- Raspberry Pi Zero W running the latest version of PGSparkLite (https://github.com/richtamblyn/PGSparkLite)

# Add dependencies for footswitches, LEDs and OLED / LCD display

- SSH to your Raspberry Pi and install the software dependencies using the following commands;

```sudo apt install -y python3-dev
sudo apt install -y python-smbus i2c-tools
sudo apt install -y python3-pil
sudo apt install -y python3-rpi.gpio
```

# Enable the I2C interface

- The I2C interface is required to use the OLED display but is disabled by default so we must enable it. Enter the following command;

```
sudo raspi-config
```

- The Raspberry Pi Software Configuration Tool should now load.
- Use the cursor keys to move the menu selection to `3 Interface Options` and press the Enter key.
- Now use the cursor keys to move the menu selection to `P5 I2C` and press the Enter key.
- A box will appear asking `Would you like the ARM I2C interface to be enabled?`
- Press Enter to say `Yes`
- A box should appear saying `The ARM I2C interface is enabled`, press Enter to close it.
- Press the Tab key twice to select `Finish` and press the Enter key to close the configuration tool.


# Modify /boot/config.txt

- When the pedal is switched on we use the Mod LED to indicate the unit has power until the pedal software takes over and shows the status via the OLED display. To do this we need to enable the GPIO serial port, enter the following to edit the config file;

```
sudo nano /boot/config.txt
```

- Page down to the bottom of the file and add the following line:

```
enable_uart=1
```

- Now find the line `dtparam=i2c_arm=on` and edit it to look like the line below. This increases the refresh speed of the OLED display;

```
dtparam=i2c_arm=on,i2c_arm_baudrate=400000
```

- Press `Ctrl+O`, then press Enter to save the changes
- Press `Ctrl+X` to exit the nano text editor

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

- Execute the following command to create a copy of the example configuration file;

```
cp config_example.py config.py
```

The config file contains the following settings, depending on the components you are using you may need to adjust some values. If you're using V2 hardware you'll need to uncomment the switches and LED at the bottom of the file.

```
###########################################################################
# PGSparkLite Pedal - Example Configuration File
#
# Copy this file to a new file called 'config.py'
# You can then make adjustments (if necessary) to that file without losing
# changes when updating the Pedal code.
###########################################################################

###########################################################################
# SocketIO URL
# ------------
# Only change this line if you're hosting the PGSparkLite server somewhere
# other than the same Raspberry Pi Zero W as this code
###########################################################################

socketio_url = 'http://localhost:5000'

################################################################
# Display Model and Address
# -------------------------
# Change the line below to match the result of 'i2cdetect -y 1'
################################################################

model = 'SSD1306' #v1 Hardware
#model = 'HD44780' #v2 Hardware
i2c_address = 0x3C #Common address for OLED
#i2c_address = 0x27 #Common address for LCD
port_expander = 'PCF8574' #v2 Hardware only
#port_expander = 'MCP23008' #v2 Hardware only
#port_expander = 'MCP23017' #v2 Hardware only

####################################################################
# Display Resolution
# -----------------------
# Comment/uncomment the lines below to suit your display resolution
####################################################################

display_height = 64 #v1 Hardware
# display_height = 32 #v1 Hardware
# display_height = 4 #v2 Hardware
display_width = 20 #v2 Hardware only

###################################################################
# OLED TrueType Font
# ------------------
# Put a custom TTF font into /lib/fonts and update the line below
###################################################################

font = 'Nouveau_IBM.ttf'
status_size = 20
preset_size = 100

################################
# Footswitches / LEDs
# -------------------
# Set the GPIO port assignments
################################

up_button_gpio = 16
down_button_gpio = 20
select_button_gpio = 21

drive_led_gpio = 26
drive_button_gpio = 5

delay_led_gpio = 12
delay_button_gpio = 6

mod_led_gpio = 14 # We use this LED as a Power indicator until the code starts up.
mod_button_gpio = 13

# Optional switches (Hardware v2)
# reverb_led_gpio = 18
# reverb_button_gpio = 24
# preset_button_gpio = 23
```

- Execute the following commands to allow the PGSparkLite-Pedal startup and shutdown scripts to run;

```
sudo chmod +x pgsparklite-pedal.sh
sudo chmod +x power_off.sh
sudo cp power_off.sh /lib/systemd/system-shutdown/power_off.sh
sudo cp pgsparklite-pedal.service /etc/systemd/system/pgsparklite-pedal.service
sudo systemctl enable pgsparklite-pedal.service
```

- Execute the following command to start the PGSparkLite Pedal service;

```
sudo systemctl start pgsparklite-pedal
```
