# Belligerent Countries IPblocklist
## Stay safe from bots and other BS

![monty python gif]https://github.com/GarretSidzaka/Belligerent_Countries_IPblocklist/blob/main/monty-python-and-the-holy-grail.gif?raw=true


### Windows setup

```
$ranges = Get-Content C:\part_aa
New-NetFirewallRule -DisplayName "Block XX" -Direction Inbound -Action Block -RemoteAddress $ranges
```
Either repeat the command or just automate this.  You can also set Outbound and repeat to prevent packets going out

### Linux setup
coming soon
