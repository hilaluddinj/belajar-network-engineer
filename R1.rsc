# 2026-02-06 08:01:59 by RouterOS 7.20.6
# system id = uk5pXzY/8YH
#
/interface bridge
add name=bridge-LAN
add name=bridge-WAN
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
/interface l2tp-client
add connect-to=192.168.40.168 disabled=no name=l2tp-out1 use-ipsec=yes \
    use-peer-dns=yes user=l2tp
/ip pool
add name=dhcp_pool0 ranges=192.168.1.2-192.168.1.254
add name=dhcp_pool1 ranges=192.168.1.2-192.168.1.254
/ip dhcp-server
add address-pool=dhcp_pool1 interface=bridge-LAN name=dhcp1
/port
set 0 name=serial0
set 1 name=serial1
/queue simple
add max-limit=2M/2M name=queue1 target=192.168.2.0/24
/routing ospf instance
add disabled=no name=ospf-r1 originate-default=if-installed router-id=1.1.1.1
/routing ospf area
add disabled=no instance=ospf-r1 name=backbone
/interface bridge port
add bridge=bridge-WAN interface=ether3
add bridge=bridge-LAN interface=ether1
/ip address
add address=192.168.1.1/24 interface=bridge-LAN network=192.168.1.0
add address=10.10.10.1/30 interface=ether2 network=10.10.10.0
/ip dhcp-client
add default-route-tables=main interface=bridge-WAN
/ip dhcp-server network
add address=192.168.1.0/24 gateway=192.168.1.1
/ip dns
set allow-remote-requests=yes servers=8.8.8.8
/ip firewall nat
add action=masquerade chain=srcnat out-interface=bridge-WAN
/routing ospf interface-template
add area=backbone disabled=no interfaces=bridge-LAN networks=192.168.1.0/24
add area=backbone disabled=no interfaces=ether2 networks=10.10.10.0/30
/system identity
set name=R1
/tool romon
set enabled=yes
