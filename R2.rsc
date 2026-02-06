# 2026-02-06 08:00:10 by RouterOS 7.20.6
# system id = QarBsPqIRRM
#
/interface bridge
add name=bridge-LAN
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/ip pool
add name=dhcp_pool0 ranges=192.168.2.2-192.168.2.254
/ip dhcp-server
add address-pool=dhcp_pool0 interface=bridge-LAN name=dhcp1
/port
set 0 name=serial0
set 1 name=serial1
/routing ospf instance
add disabled=no name=ospf-r2 router-id=2.2.2.2
/routing ospf area
add disabled=no instance=ospf-r2 name=backbone
/interface bridge port
add bridge=bridge-LAN interface=ether1
/interface l2tp-server server
set enabled=yes use-ipsec=yes
/ip address
add address=192.168.2.1/24 interface=bridge-LAN network=192.168.2.0
add address=10.10.10.2/30 interface=ether2 network=10.10.10.0
add address=10.10.20.1/30 interface=ether3 network=10.10.20.0
/ip dhcp-client
add add-default-route=no default-route-tables=main interface=ether5
/ip dhcp-server network
add address=192.168.2.0/24 dns-server=8.8.8.8 gateway=192.168.2.1
/ip dns
set allow-remote-requests=yes
/ppp secret
add local-address=172.10.10.1 name=l2tp remote-address=172.10.10.2
/routing ospf interface-template
add area=backbone disabled=no interfaces=bridge-LAN networks=192.168.2.0/24
add area=backbone disabled=no interfaces=ether2 networks=10.10.10.0/30
add area=backbone disabled=no interfaces=ether3 networks=10.10.20.0/30
/system identity
set name=R2-ISP2
/tool romon
set enabled=yes
