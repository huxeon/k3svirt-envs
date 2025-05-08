ip link add name br0 type bridge
ip link set dev br0 up
ip addr add 192.168.100.1/24 dev br0

mkdir -p /dev/net
mknod /dev/net/tun c 10 200
chmod 0666 /dev/net/tun

iptables -t nat -A POSTROUTING -s 192.168.100.0/24 -o eth0 -j MASQUERADE
iptables -t nat -A PREROUTING -i eth0 -p tcp --dport 5557 -j ACCEPT
iptables -t nat -A PREROUTING -i eth0 -p tcp --dport 5558 -j ACCEPT
iptables -t nat -A PREROUTING -i eth0 -j DNAT --to-destination 192.168.100.2
iptables -A FORWARD -i eth0 -o br0 -m state --state RELATED,ESTABLISHED -j ACCEPT
iptables -A FORWARD -i br0 -o eth0 -j ACCEPT

cat << EOF > /etc/dnsmasq.conf
interface=br0
dhcp-range=192.168.100.100,192.168.100.200,24h
dhcp-host=52:54:00:ab:cd:ef,192.168.100.2,vm,infinite
EOF
dnsmasq

cat << EOF > /etc/libvirt/qemu.conf
user = "root"
group = "root"
dynamic_ownership = 1
remember_owner = 0
namespaces = [ ]
cgroup_controllers = [ ]
EOF
libvirtd -d && virtlogd -d
