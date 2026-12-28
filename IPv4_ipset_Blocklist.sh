#check for exceptions
if [ "$EUID" -ne 0 ]
  then echo "Please run as root"
  exit
fi
if ipset --help > /dev/null; then
echo "ipset already installed"
else
echo "please install ipset"
exit 1
fi
#create new set
ipset -N -! belligerent hash:net maxelem 1000000

for ip in $(cat IPv4_BlockList.txt); do
  ipset add belligerent $ip -q
done

echo "Completed creating ipset table"
echo "Run these commands:"
echo "iptables -I INPUT -m set --match-set belligerent src -j DROP"
echo "and make them persistent with:"
echo "ipset save > /etc/ipset.conf"
exit 0
