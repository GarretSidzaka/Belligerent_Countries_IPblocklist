# Belligerent Countries IPblocklist
## Stay safe from bots and other BS

![monty python gif](https://github.com/GarretSidzaka/Belligerent_Countries_IPblocklist/blob/main/monty-python-and-the-holy-grail.gif)

### Introduction
Blocks all IP address blocks via CIDR from Afghanistan, Belarus, China, Iran, North Korea, Russia.

### Windows setup

```
powershell.exe -noprofile -executionpolicy bypass -file .\IPv4_powershell_Blocklist.ps1
```


### Linux setup
Linux requres iptables as well as ipset to be present in the system. 
```
sudo su
chmod +x IPv4_ipset_Blocklist.sh
./IPv4_ipset_Blocklist.sh
iptables -I INPUT -m set --match-set belligerent src -j DROP
ipset save > /etc/ipset.conf
```
