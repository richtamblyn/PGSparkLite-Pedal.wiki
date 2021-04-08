# Component List

The following components are used to create the PGSparkLite pedal:

| Description                                  | Quantity | Example Supplier (UK)                                                                                                           | Notes                                                                                                                                  |
| -------------------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| Enclosure (Black)                            | 1        | [rswww](https://uk.rs-online.com/web/p/general-purpose-enclosures/1325382/)                                                     | Material is important. The enclosure you choose should be plastic to allow for WiFi and Bluetooth communications without interference. |
| Self Adhesive Rubber Feet x 4                | 1        | [ebay](https://www.ebay.co.uk/itm/SQUARE-3M-SELF-ADHESIVE-RUBBER-FEET-RUBBER-Sticky-BUMPONS-GRIP-LEGS-Small-Large/393072186875) | Available from lots of other suppliers too.                                                                                            |
| LED (Red)                                    | 3        | [rswww](https://uk.rs-online.com/web/p/leds/2285988/)                                                                           | Minimum order of 5. Colour is entirely up to you...                                                                                    |
| 330R Resistor                                | 3        | [rswww](https://uk.rs-online.com/web/p/through-hole-fixed-resistors/0135825/)                                                   | Minimum order of 10.                                                                                                                   |
| 2 x SPST                                     | 3        | [ebay](https://www.ebay.co.uk/itm/2x-Momentary-Non-Latching-Off-On-Push-Button-Foot-Switch-SPST-x2-Footswitch-UK/193848612868)  | Available from lots of other suppliers but must be SPST.                                                                               |
| OLED 128x64 SSD1306 Display (White)                  | 1        | [ebay](https://www.ebay.co.uk/itm/4PIN-0-96-inch-128X64-OLED-Display-Module-For-Arduino-I2C/333899872465)                       | Available from lots of other suppliers too.                                                                                            |
| Bezel Surround                               | 1        | [ebay](https://www.ebay.co.uk/itm/Bezel-surround-mount-for-0-96-OLED-128X64-SSD1306-Display-Arduino-Rasp-Pi/352939498391)       | Optional. Gives a good finish to your pedal.                                                                                           |
| Raspberry Pi Zero W                          | 1        | [The Pi Hut](https://thepihut.com/collections/raspberry-pi/products/raspberry-pi-zero-wh-with-pre-soldered-header)              | If you're feeling brave go for the 'no header' option and hard wire...                                                                 |
| 16GB SD Card                                 | 1        | [The Pi Hut](https://thepihut.com/products/noobs-preinstalled-sd-card)                                                          | Available from other suppliers but why not grab a SD card at the same time as the Pi?                                                  |
| 5.5mm Barrel Jack Chassis Mount              | 1        | [ebay](https://www.ebay.co.uk/itm/2-1MM-X-5-5MM-PANEL-CHASSIS-MOUNT-DC-SOCKET-CHARGER-POWER-JACK-PLUG-SMALL/224043216434)       | Optional. You could choose to use a panel mount thru connector or internal battery pack.                                               |
| USB to Barrel Jack Cable                     | 1        | [ebay](https://www.ebay.co.uk/itm/5V-1A-2A-USB-A-to-5-5mm-Barrel-Jack-Plug-Male-DC-Power-Charger-AC-Adapter-Cable/223294621626) | Optional. You could choose to use a panel mount thru connector or internal battery pack.                                               |
| Pack of Dupont Jumper Wires (Male to Female) | 1        | [ebay](https://www.ebay.co.uk/itm/40PCS-DUPONT-JUMP-WIRES-M-F-M-M-F-F-JUMPER-BREADBOARD-CABLES-FOR-DIY-ARDUINO/223799053149)    | Most will need their male ends lopped off but can also be used as extension cables for debugging / re-routing                          |

# GPIO Pin Table

| Pin Number | GPIO Number   | Description         |
| ---------- | ------------- | ------------------- |
| 1          | N/A           | OLED Power In (VDD) |
| 2          | N/A           | 5V Power Input      |
| 3          | 2 (SDA)       | OLED SDA            |
| 5          | 3 (SCL)       | OLED SCK            |
| 8          | 14 (TXD)      | Mod LED Anode       |
| 9          | N/A           | 5V Power Ground     |
| 14         | N/A           | OLED GND (Ground)   |
| 29         | 5             | Drive Footswitch    |
| 31         | 6             | Delay Footswitch    |
| 32         | 12 (PWM0)     | Delay LED Anode     |
| 33         | 13 (PWM1)     | Mod Footswitch      |
| 34         | N/A           | LEDs Ground         |
| 36         | 16            | Up Footswitch       |
| 37         | 26            | Drive LED Anode     |
| 38         | 20 (PCM_DIN)  | Down Footswitch     |
| 39         | N/A           | Footswitches Ground |
| 40         | 21 (PCM_DOUT) | Select Footswitch   |

# Wiring Diagram

Just a note with regards the OLED display; Some come with the GND and VDD inputs reversed so ensure that your wiring matches your display rather than my diagram.

![Wiring Diagram](assets/images/v1/PGSparkLite-Pedal_bb.png)