# Overview

If you'd like to install the additional hardware components to support control of [PGSparklite](https://github.com/richtamblyn/PGSparkLite) using an expression pedal, you've come to the right place!

![PGSparkLite Pedal](https://raw.githubusercontent.com/wiki/richtamblyn/PGSparkLite-Pedal/assets/images/PGSparkLite_v3_Hardware.jpg)


## History

The original intention of this mini-project was to create a Wah-wah effect using the Guitar EQ introduced in the latest firmware upgrade to the Spark 40 Amp. Unfortunately the speed of processing required to update five EQ settings simultaneously whilst playing meant that it wasn't possible to create a realistic (or usable) Wah sound. My research was not wasted though as it was possible to control a single effect parameter without noticeable delay.

## What can it do?

By default, the expression pedal will control the master volume knob of your selected Amp. 

You can assign any knob parameter to the expression pedal simply by double-clicking it (or double tapping on a mobile/tablet) in the [PGSparkLite](https://github.com/richtamblyn/PGSparkLite) web app. When assigned, the knob parameter is surrounded by a dashed border. Double-clicking (or tapping) the knob parameter again, returns the expression pedal to the default behaviour.

![Parameter selected for expression pedal control](assets/images/exp-pedal/parameter-selected.JPG)

# Prerequisites

- Raspberry Pi Zero W running the latest version of PGSparkLite (https://github.com/richtamblyn/PGSparkLite)
- A completed PGSparklite-Pedal build. Both hardware version 1 and 2 are supported (https://github.com/richtamblyn/PGSparkLite-Pedal/wiki)

# Component List

The following components are required:

| Description                                    | Quantity | Example Supplier (UK)                                     | Notes                                           |
| ---------------------------------------------- | -------- | --------------------------------------------------------- | ----------------------------------------------- |
| ADS1115 16 Bit I2C Analog-to-Digital Converter | 1        | [Amazon](https://www.amazon.co.uk/gp/product/B07RGHK4PT/) |                                                 |
| 1/4" Stereo Female Jack Panel Mount Socket     | 1        | [Amazon](https://www.amazon.co.uk/gp/product/B07CPMMDRR/) | Sold in pack of 2                               |
| M-Audio EX-P - Expression Pedal                | 1        | [Amazon](https://www.amazon.co.uk/gp/product/B000NLRWEI/) | Optional if you already own an expression pedal |

# GPIO Pin Table

| PIN Number | GPIO Number | Description                 |
| ---------- | ----------- | --------------------------- |
| 4          | N/A         | ADS1115 VDD (5V)            |
| 13         | 27          | ADS1115 SCL                 |
| 15         | 22          | ADS1115 SDA                 |
| 17         | N/A         | Jack Socket Ring (3V)       |
| 20         | N/A         | Jack Socket Sleeve (Ground) |
| 25         | N/A         | ADS1115 GND (Ground)        |

# Wiring Diagram

This diagram shows the wiring required to add Expression Pedal support only. It is fully compatible with the wiring required for both hardware version 1 and 2 of the [PGSparkLite-Pedal](https://github.com/richtamblyn/PGSparkLite-Pedal) build. 

**NOTE:** The Jack Socket Tip is wired to the A0 pin on the ADS1115 board. Your Jack Socket may also look different to the one shown in the diagram.

![Expression Pedal Wiring](assets/images/exp-pedal/exp-pedal-wiring.JPG)

# Software Setup

You'll need the latest versions of PGSparkLite and PGSparkLite-Pedal to use the expression pedal.

- SSH to your Raspberry PI and enter the following commands to update the software;

```
cd ~/PGSparkLite
git pull
cd ~/PGSparkLite-Pedal
git pull
```
## Add extra I2C bus

We're going to add an extra I2C bus via software to support our new Analog-to-digital converter.

- Execute the following command to edit the `config.txt` file;

```
sudo nano /boot/config.txt
```

- Page down to the line that begins `dtparam=i2c_arm=on`
- Add a line underneath and enter the following;

```
dtoverlay=i2c-gpio,bus=4,i2c_gpio_delay_us=1,i2c_gpio_sda=22,i2c_gpio_scl=27
```

 - Press `CTRL+O`, then press Enter to save the changes
 - Press `CTRL+X` to exit the nano text editor

## Install Adafruit ADS1115 drivers

- To install drivers for the ADS1115 board, enter the following commands;

```
cd ~
git clone https://github.com/adafruit/Adafruit_Python_ADS1x15
cd Adafruit_Python_ADS1x15
sudo python3 setup.py install
```

- We now need to reboot the Raspberry Pi before we can continue the setup, enter the following command to restart;

```
sudo reboot
```

## Calibrate Expression Pedal

The voltage output by expression pedals can vary by model. In order for us to accurately control the value of a parameter, we must measure the minimum and maximum voltage of the pedal we're going to use. Included in the latest version of the PGSparkLite-Pedal software is a utility for just such a task.

- Plug your expression pedal into the Jack socket
- SSH to your Raspberry Pi
- To run the 'Expression Pedal Calibrator' utility enter the following commands;

```
cd ~/PGSparkLite-Pedal/utils
sudo python3 expression_pedal_calibrator.py
```

- Move the expression pedal backwards and forwards, to the very top and bottom of its range.
- The voltage measured will be shown as you do this. 
- An example of the output of the calibrator utility is shown below (shortened for brevity);

```
PGSparkLite-Pedal - Expression Pedal Calibrator
-----------------------------------------------
Move your expression pedal to the top and bottom of its range while we measure the voltage output for 20 seconds.

Voltage is 8
Voltage is 26435
Voltage is 26413
Voltage is 19345
Voltage is 7
Voltage is 7
...More measurements...
Voltage is 26445
-----------------------------------------------
Add the following values to the config.txt file
-----------------------------------------------

expression_max_voltage = 26445
expression_min_voltage = 7
```

- Make a note of the values shown, you'll need them for the next step.

## Update PGSparkLite-Pedal configuration

- Open the PGSparkLite-Pedal configuration file in the nano text editor using the following command;

``` 
nano ~/PGSparkLite-Pedal/config.txt
```

- Scroll to the bottom of the file.
- If you can't see settings for 'Expression Pedal Support' add the following lines below;

```
expression_pedal = True
expression_adc_channel = 0
expression_adc_gain = 2
expression_max_voltage = 32767
expression_min_voltage = 10
expression_precision = 0.005
```

- Change the `expression_max_voltage` and `expression_min_voltage` properties to the values you measured earlier.
- Press `CTRL+O`, then press Enter to save the changes
- Press `CTRL+X` to exit the nano text editor

## Restart PGSparkLite-Pedal Service

- To begin using your expression pedal we just need to restart the PGSparkLite-Pedal service to load the new configuration;

```
sudo service pgsparklite-pedal restart
```