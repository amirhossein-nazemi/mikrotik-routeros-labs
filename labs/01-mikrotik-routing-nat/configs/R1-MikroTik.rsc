/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
/ip pool
add name=IT_Pool ranges=192.168.20.10-192.168.20.20
add name=Office_Pool ranges=192.168.10.10-192.168.10.20
/ip dhcp-server
add address-pool=IT_Pool interface=ether3 name=dhcp2
add address-pool=Office_Pool interface=ether2 name=dhcp1
/ip address
add address=192.168.10.1/24 comment="Office Gateway" interface=ether2 \
    network=192.168.10.0
add address=192.168.20.1/24 comment="IT Gateway" interface=ether3 network=\
    192.168.20.0
/ip dhcp-client
add interface=ether1 name=client1
/ip dhcp-server network
add address=192.168.10.0/24 dns-server=8.8.8.8 gateway=192.168.10.1
add address=192.168.20.0/24 dns-server=8.8.8.8 gateway=192.168.20.1
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/system identity
set name=R1-Mikrotik
