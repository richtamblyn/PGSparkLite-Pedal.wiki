# Component List

The following components are used to create the PGSparkLite Version 2 pedal:

| Description                                  | Quantity | Example Supplier (UK)                                                                                                           | Notes                                                                                                                                  |
| -------------------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| Enclosure (Black)                            | 1        | [ebay](https://www.ebay.co.uk/itm/PL2984BK-Plastic-Project-Enclosure-Case-206mm-x-279mm-x-30mm-ABS-Black-GAINTA/292908210260)   | Material is important. The enclosure you choose should be plastic to allow for WiFi and Bluetooth communications without interference. |
| Self Adhesive Rubber Feet x 4                | 1        | [ebay](https://www.ebay.co.uk/itm/SQUARE-3M-SELF-ADHESIVE-RUBBER-FEET-RUBBER-Sticky-BUMPONS-GRIP-LEGS-Small-Large/393072186875) | Available from lots of other suppliers too.                                                                                            |
| Veroboard \ Stripboard                       | 2        | [ebay](https://www.ebay.co.uk/itm/Universal-PCB-Strip-Grid-HP-25mm-x-64mm-Stripboard-Veroboard/143208087934)                    | Used for LED resistor circuits. Each board can be cut in half.
| LED (Red)                                    | 4        | [rswww](https://uk.rs-online.com/web/p/leds/2285988/)                                                                           | Minimum order of 5. Colour is entirely up to you...                                                                                    |
| 330R Resistor                                | 4        | [rswww](https://uk.rs-online.com/web/p/through-hole-fixed-resistors/0135825/)                                                   | Minimum order of 10.                                                                                                                   |
| 2 x SPST                                     | 4        | [ebay](https://www.ebay.co.uk/itm/2x-Momentary-Non-Latching-Off-On-Push-Button-Foot-Switch-SPST-x2-Footswitch-UK/193848612868)  | Available from lots of other suppliers but must be SPST.                                                                               |
| 20x4 LCD Display (with I2C Backpack)         | 1        | [ebay](https://www.ebay.co.uk/itm/With-Without-IIC-I2C-2004-20X4-Character-LCD-Module-Display-Blue-Green-Arduino/263128525818)  | Available from lots of other suppliers too.                                                                                            |
| LCD Bezel Surround                           | 1        | [ebay](https://www.ebay.co.uk/itm/LCD-Bezel-for-2004-LCD-display-c-w-spacers-Blots-Nuts-Hard-to-find-item/143945322822)         | Optional. Gives a good finish to your pedal.                                                                                           |
| Raspberry Pi Zero W                          | 1        | [The Pi Hut](https://thepihut.com/collections/raspberry-pi/products/raspberry-pi-zero-wh-with-pre-soldered-header)              | If you're feeling brave go for the 'no header' option and hard wire...                                                                 |
| 16GB SD Card                                 | 1        | [The Pi Hut](https://thepihut.com/products/noobs-preinstalled-sd-card)                                                          | Available from other suppliers but why not grab a SD card at the same time as the Pi?                                                  |
| 5.5mm Barrel Jack Chassis Mount              | 1        | [ebay](https://www.ebay.co.uk/itm/2-1MM-X-5-5MM-PANEL-CHASSIS-MOUNT-DC-SOCKET-CHARGER-POWER-JACK-PLUG-SMALL/224043216434)       | Optional. You could choose to use a panel mount thru connector or internal battery pack.                                               |
| USB to Barrel Jack Cable                     | 1        | [ebay](https://www.ebay.co.uk/itm/5V-1A-2A-USB-A-to-5-5mm-Barrel-Jack-Plug-Male-DC-Power-Charger-AC-Adapter-Cable/223294621626) | Optional. You could choose to use a panel mount thru connector or internal battery pack.                                               |
| Toggle Switch                                | 1        | [ebay](https://www.ebay.co.uk/itm/toggle-switch-basic-on-off-electronic-component-solder-hornby-panel-board-diy/273658644919)   | Optional Power Switch.
| Pack of Dupont Jumper Wires (Male to Female) | 1        | [ebay](https://www.ebay.co.uk/itm/40PCS-DUPONT-JUMP-WIRES-M-F-M-M-F-F-JUMPER-BREADBOARD-CABLES-FOR-DIY-ARDUINO/223799053149)    | Most will need their male ends lopped off but can also be used as extension cables for debugging / re-routing                          |

# GPIO Pin Table

| Pin Number | GPIO Number   | Description         |
| ---------- | ------------- | ------------------- |
| 1          | N/A           | LCD Power In (VDD)  |
| 2          | N/A           | 5V Power Input      |
| 3          | 2 (SDA)       | LCD SDA             |
| 5          | 3 (SCL)       | LCD SCL             |
| 6          | N/A           | LCD GND (Ground)    |
| 8          | 14 (TXD)      | Mod LED Anode       |
| 9          | N/A           | 5V Power Ground     |
| 12         | 18            | Reverb LED Anode    |
| 14         | N/A           | LEDs Ground         |
| 16         | 23            | Preset Footswitch   |
| 18         | 24            | Reverb Footswitch   |
| 29         | 5             | Drive Footswitch    |
| 31         | 6             | Delay Footswitch    |
| 32         | 12 (PWM0)     | Delay LED Anode     |
| 33         | 13 (PWM1)     | Mod Footswitch      |
| 36         | 16            | Up Footswitch       |
| 37         | 26            | Drive LED Anode     |
| 38         | 20 (PCM_DIN)  | Down Footswitch     |
| 39         | N/A           | Footswitches Ground |
| 40         | 21 (PCM_DOUT) | Select Footswitch   |

# Wiring Diagram

![Wiring Diagram](assets/images/v2/PGSparkLite_V2_Wiring_Diagram.JPG)