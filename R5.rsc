# 2026-02-06 08:02:45 by RouterOS 7.20.6
# system id = YotwBNOmZrH
#
/interface bridge
add name=bridge-LAN
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
/ip pool
add name=dhcp_pool0 ranges=192.168.5.2-192.168.5.254
/ip dhcp-server
add address-pool=dhcp_pool0 interface=bridge-LAN name=dhcp1
/port
set 0 name=serial0
set 1 name=serial1
/routing ospf instance
add disabled=no name=ospf-r5 router-id=5.5.5.5
/routing ospf area
add disabled=no instance=ospf-r5 name=backbone
/interface bridge port
add bridge=bridge-LAN interface=ether2
/ip address
add address=20.20.1.1/30 interface=ether1 network=20.20.1.0
add address=192.168.5.1/24 interface=bridge-LAN network=192.168.5.0
/ip dhcp-client
# Interface not active
add interface=*2
/ip dhcp-server network
add address=192.168.5.0/24 dns-server=8.8.8.8 gateway=192.168.5.1
/routing ospf interface-template
add area=backbone disabled=no interfaces=bridge-LAN networks=192.168.5.0/24
add area=backbone disabled=no interfaces=ether1 networks=20.20.1.0/30
/system identity
set name=R5
/tool romon
set enabled=yes
