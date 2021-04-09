This page gives you an overview on what to expect when using the PGSparkLite pedal (Version 2 hardware).

## Powering Up

### Mod LED indicator
When you power up the pedal, the Mod LED will illuminate to show that the unit has power. It will flicker occasionally to indicate activity as the Raspberry Pi gets itself ready.

![Boot](assets/images/v2/Pedal_Startup_LED.jpg)


### Booting
Once the PGSparkLite software has started, it gives you updates on the bootup status using the LCD display.

![Booting](assets/images/v2/Pedal_Booting.jpg)

### Software Version Message
The software version is shown while the Pedal attempts to connect to your Spark. If you're experiencing issues it may be useful to jot down this information to aid troubleshooting.

![Version](assets/images/v2/Pedal_Version.jpg)

### Connection Issues

If for some reason the pedal cannot connect to your amp it will display the following message. It will continue to try and connect to the amp, logging the number of attempts as it goes. 

![Connection_Issue](assets/images/v2/Pedal_Is_Amp_On.jpg)

## Normal Usage

On connecting to the amp, the last used preset is selected by default; Amp Preset 1 in this case. This is indicated by the 'A' in front of the preset number. The name of the preset and the BPM of the delay are also shown.

Tap the Drive, Delay, Reverb or Mod switches to turn the Drive, Delay, Reverb or Mod pedals on or off.

![Ready](assets/images/v2/Pedal_Ready_For_Use.jpg)

### Changing Presets
To change the preset, tap the Up or Down switches to move through the numbers. To indicate that a preset is not yet selected, it is followed by an asterisk.

![Unselected_Preset](assets/images/v2/Pedal_Unselected_Preset.jpg)

Tap the Select switch to change to the preset. Once selected, the asterisk disappears and the On/Off LEDs are updated to reflect the new Preset settings. The Drive, Delay, Reverb and Mod pedals are On in the image below, this is indicated by all four LEDs being lit.

![Selected_Preset](assets/images/v2/Pedal_Selected_Preset.jpg)

## User Presets
You can also cycle through presets you have created using the [PGSparkLite web interface](https://github.com/richtamblyn/PGSparkLite); 

Tap the Preset switch to change the preset mode to 'User' (Tapping the Preset switch again will return you to the 'Amp' presets).

You will now see the letter 'U' in front of the preset number to indicate this is a User preset and the asterisk to indicate the preset is not yet selected. 

The preset names are also shown as you cycle through the list (this feature is not available with Amp presets currently).

![User_Preset](assets/images/v2/Pedal_User_Preset.jpg)

Select the preset in the same way as an Amp preset by tapping the Select switch. The asterisk disappears and the On/Off LEDs are updated to reflect the new Preset settings.

![User_Preset_Selected](assets/images/v2/Pedal_User_Preset_Selected.jpg)

## Shutting Down

While you can just remove the power to your pedal, it's better if you give it a fighting chance and let it shutdown nicely.

Press the Mod switch for 5 seconds until you see the following message:

![ShuttingDown](assets/images/v2/Pedal_Shutting_Down.jpg)

When the pedal is ready for the power to be removed, you'll see the following message:

![ReadyToPowerOff](assets/images/v2/Pedal_Safe_To_PowerOff.jpg)

Now unplug the power, pack up your amp and go.