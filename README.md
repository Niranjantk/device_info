### device_infox
** This is a Expirimental project for the learning purpose **


# Plugin for accessing the Mobile Phone Utilities

# ** To create the plugin project : "flutter create --org com."organization_name" --template = plugin --platforms = "sepcific_platforms(like: android, ios ets)" "plugin_name" **

** Features That this Plugin can Access **

1. Battery Level
2. Wifi
3. Bluetooth
4. Torch


## right now implimented only the Battery Level Checker

# How to use it 

1. STEP 1 : Import the plugin to You'r project 
2. STEP 2 : For now to Access the Battery level function you can use the 
[getBatteryLevel()] This will return the num type variable

Example of the use case :

# In the function 
  num battery = 0;
  Future<void> getbatteryLevel() async {
    final batteryLevel = await customPopUps.getBatteryLevel();
    setState(() {
      battery = batteryLevel??0;
    });
  }

# Calling 

Text(battery.toString()),
            ElevatedButton(
              onPressed: () {
                getbatteryLevel();
              },
              child: Text("Get the battery level"),)


Thank You :)

