# Belligerent Countries IPblocklist
## Stay safe from bots and other BS

<img width="220" height="220" alt="image" src="https://github.com/user-attachments/assets/db3aed9e-3447-4cfc-ba06-b8e42000c3c8" />


### Windows setup

```
$ranges = Get-Content C:\part_aa
New-NetFirewallRule -DisplayName "Block XX" -Direction Inbound -Action Block -RemoteAddress $ranges
```
Either repeat the command or just automate this.  You can also set Outbound and repeat to prevent packets going out

### Linux setup
coming soon
