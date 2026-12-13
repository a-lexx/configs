
# device: cap1
# ros: 7.24.4
# date: 2026-09-18

# 2026-09-18 22:22:30 by RouterOS 7.24.4
# software id = 3F7J-94KR
#
# model = C52iG-5HaxD2HaxD
# serial number = HJW0AKBBJG4
/interface bridge
add name=bridge1
/interface ethernet
set [ find default-name=ether1 ] comment=isp
set [ find default-name=ether2 ] comment=cap3
set [ find default-name=ether3 ] comment=cap2
set [ find default-name=ether4 ] comment=kitchen
set [ find default-name=ether5 ] comment=1519-1515
/interface wireguard
add comment="Home WireGuard server" listen-port=51820 mtu=1420 name=wg-home
/interface vlan
add interface=bridge1 name=vlan20-guest vlan-id=20
/interface ethernet switch
set switch1 cpu-flow-control=yes
/interface list
add name=LAN
add name=WAN
add comment="WireGuard interfaces" name=WG
/interface wifi channel
add band=5ghz-ax disabled=no frequency=2300-7300 name="5G AX" \
    reselect-interval=12h..1d skip-dfs-channels=all width=20/40/80mhz
add band=2ghz-ax disabled=no frequency=2300-7300 name="2.4 AX" \
    reselect-interval=12h..1d skip-dfs-channels=all width=20/40mhz
add band=5ghz-ac disabled=no frequency=2300-7300 name="5G AC" \
    reselect-interval=12h..1d skip-dfs-channels=all width=20/40/80mhz
add band=2ghz-n disabled=no frequency=2300-7300 name="2.4 AC" \
    reselect-interval=12h..1d skip-dfs-channels=all width=20/40mhz
/interface wifi datapath
add bridge=bridge1 disabled=no name=dp-home
/interface wifi security
add authentication-types=wpa2-psk,wpa3-psk disabled=no ft=yes ft-over-ds=yes \
    name=sec1 wps=disable
/interface wifi configuration
add channel="5G AX" comment=5gz country=Ukraine datapath=dp-home disabled=no \
    multicast-enhance=enabled name=5hz-ax security=sec1 ssid=1519
add channel="2.4 AX" comment=2.4gz country=Ukraine datapath=dp-home disabled=\
    no multicast-enhance=enabled name=2.4hz-ax security=sec1 ssid=1519_2.4
add channel="5G AC" channel.frequency=5805 comment=5gz country=Ukraine \
    datapath=dp-home disabled=no multicast-enhance=enabled name=5hz-ac \
    security=sec1 ssid=1519
add channel="2.4 AC" channel.frequency=2412 comment=2.4gz country=Ukraine \
    datapath=dp-home disabled=no multicast-enhance=enabled name=2.4hz-ac \
    security=sec1 ssid=1519_2.4
/interface wifi
# operated by CAP 172.18.2.2, traffic processing on CAP
add configuration=2.4hz-ax disabled=no name=cap-wifi1 radio-mac=\
    F4:1E:57:88:4C:12
# operated by CAP 172.18.2.2, traffic processing on CAP
add configuration=5hz-ax disabled=no name=cap-wifi2 radio-mac=\
    F4:1E:57:88:4C:11
# operated by CAP 172.18.2.3, traffic processing on CAP
add configuration=5hz-ac disabled=no name=cap-wifi3 radio-mac=\
    2C:C8:1B:59:A6:19
# operated by CAP 172.18.2.3, traffic processing on CAP
add configuration=2.4hz-ac disabled=no name=cap-wifi4 radio-mac=\
    2C:C8:1B:59:A6:18
/ip pool
add name=lan_pool ranges=172.18.2.100-172.18.2.200
add name=guest_dhcp_pool ranges=192.168.20.100-192.168.20.200
/ip dhcp-server
add address-pool=lan_pool interface=bridge1 lease-time=12h name=dhcp-lan
add address-pool=guest_dhcp_pool interface=vlan20-guest lease-time=12h name=\
    dhcp-guest
/queue simple
add max-limit=5M/5M name=guest-limit target=192.168.20.0/24
/routing table
add disabled=no fib name=1515
/interface bridge port
add bridge=bridge1 interface=ether2
add bridge=bridge1 interface=ether3
add bridge=bridge1 interface=ether4
add bridge=bridge1 ingress-filtering=no interface=*12
add bridge=bridge1 ingress-filtering=no interface=*11
/ip firewall connection tracking
set udp-timeout=10s
/ip neighbor discovery-settings
set discover-interface-list=LAN
/ipv6 settings
set disable-ipv6=yes
/interface list member
add interface=bridge1 list=LAN
add interface=ether1 list=WAN
add interface=ether5 list=WAN
add interface=ether2 list=LAN
add interface=ether3 list=LAN
add interface=ether4 list=LAN
add interface=wg-home list=WG
/interface wifi cap
set caps-man-addresses=172.18.2.1 discovery-interfaces=bridge1 enabled=yes \
    slaves-datapath=dp-home
/interface wifi capsman
set enabled=yes interfaces=bridge1 package-path="" require-peer-certificate=\
    no upgrade-policy=none
/interface wifi provisioning
add action=create-enabled disabled=no master-configuration=5hz-ax radio-mac=\
    F4:1E:57:88:4C:11
add action=create-enabled disabled=no master-configuration=2.4hz-ax \
    radio-mac=F4:1E:57:88:4C:12
add action=create-enabled disabled=no master-configuration=2.4hz-ac \
    radio-mac=2C:C8:1B:59:A6:18
add action=create-enabled disabled=no master-configuration=5hz-ac radio-mac=\
    2C:C8:1B:59:A6:19
add action=create-dynamic-enabled disabled=no master-configuration=5hz-ax \
    radio-mac=04:F4:1C:4D:12:D6 supported-bands=5ghz-ax
add action=create-dynamic-enabled disabled=no master-configuration=2.4hz-ax \
    radio-mac=04:F4:1C:4D:12:D7 supported-bands=2ghz-ax
/interface wireguard peers
add allowed-address=192.168.90.2/32 client-address=192.168.90.2/32 \
    client-dns=192.168.90.1 client-endpoint=hjw0akbbjg4.sn.mynetname.net \
    client-listen-port=51820 comment=iphone-ok interface=wg-home name=\
    iphone-ok public-key="Vv2OPuwmCpUgVuoMVHYquFAuSg2XZ4KWNkdW367qJhU="
add allowed-address=192.168.90.3/32 client-address=192.168.90.3/32 \
    client-dns=192.168.90.1 client-endpoint=hjw0akbbjg4.sn.mynetname.net \
    client-listen-port=51820 comment=samsung-ok interface=wg-home name=\
    samsung-ok public-key="f/YMkVrDvKa+pzrBJDNp+Tek8IW5jDIDSI04EM2xri8="
add allowed-address=192.168.90.10/32,172.18.3.0/24 comment=\
    "country cAP ac2 and LAN" interface=wg-home name=country-cap public-key=\
    "glgjb8z33KeUrLBFiZqB7/KrNiaYzP7BDGYCL1OAUHc="
/ip address
add address=172.18.2.1/24 comment=LAN interface=bridge1 network=172.18.2.0
add address=192.168.20.1/24 comment=GuestWifi interface=vlan20-guest network=\
    192.168.20.0
add address=159.224.176.54/24 comment=ISP interface=ether1 network=\
    159.224.176.0
add address=192.168.88.50/24 comment=Interlink interface=ether5 network=\
    192.168.88.0
add address=192.168.90.1/24 comment="WireGuard subnet" interface=wg-home \
    network=192.168.90.0
/ip cloud
set ddns-enabled=yes
/ip dhcp-server network
add address=172.18.2.0/24 dns-server=172.18.2.10,172.18.2.1,1.1.1.1 gateway=\
    172.18.2.1
add address=192.168.20.0/24 dns-server=172.18.2.1,1.1.1.1 gateway=\
    192.168.20.1
/ip dns
set allow-remote-requests=yes servers=109.86.2.2,1.1.1.1
/ip firewall address-list
add address=192.168.88.0/24 comment="interlink subnet" list=InetAllowList
add address=172.18.2.0/24 comment="vlan1 subnet" list=InetAllowList
add address=172.18.2.0/24 comment="vlan1 subnet" list=vlan1
add address=159.224.176.54 comment=public_ip list=public_ip
add address=172.18.2.10 comment=docker_centurion list=docker
add address=192.168.88.0/24 comment="interlink subnet" list=PingAllowList
add address=103.21.244.0/22 comment=CLOUD list=NotTrapIP
add address=103.22.200.0/22 comment=CLOUD list=NotTrapIP
add address=103.31.4.0/22 comment=CLOUD list=NotTrapIP
add address=104.16.0.0/13 comment=CLOUD list=NotTrapIP
add address=104.24.0.0/14 comment=CLOUD list=NotTrapIP
add address=108.162.192.0/18 comment=CLOUD list=NotTrapIP
add address=131.0.72.0/22 comment=CLOUD list=NotTrapIP
add address=141.101.64.0/18 comment=CLOUD list=NotTrapIP
add address=162.158.0.0/15 comment=CLOUD list=NotTrapIP
add address=172.64.0.0/13 comment=CLOUD list=NotTrapIP
add address=173.245.48.0/20 comment=CLOUD list=NotTrapIP
add address=188.114.96.0/20 comment=CLOUD list=NotTrapIP
add address=190.93.240.0/20 comment=CLOUD list=NotTrapIP
add address=197.234.240.0/22 comment=CLOUD list=NotTrapIP
add address=198.41.128.0/17 comment=CLOUD list=NotTrapIP
add address=172.18.2.0/24 comment="vlan1 subnet" list=NotTrapIP
add address=192.168.88.0/24 comment="interlink subnet" list=NotTrapIP
add address=91.231.190.48 comment=ahilusua list=NotTrapIP
add address=192.168.88.0/24 comment=5-th_floor list="interlink subnet"
add address=91.242.197.5 comment=kovalyn list=NotTrapIP
add address=3.77.36.174 comment=sc-office list=NotTrapIP
add address=85.209.45.90 list=NotTrapIP
add address=46.173.139.45 comment="ahilusua mikrotik nashnet" list=\
    PingAllowList
add address=91.231.190.48 comment=ahilusua list=PingAllowList
add address=91.123.158.14 list=NotTrapIP
add address=192.168.90.2/31 comment="WireGuard phones" list=InetAllowList
add address=172.18.2.0/24 comment="Home LAN" list=WG-Country-Dest
add address=192.168.101.0/24 comment="via 192.168.88.20" list=WG-Country-Dest
add address=193.151.252.0/22 comment="via 192.168.88.20 TV infra" list=\
    WG-Country-Dest
add address=91.123.144.16 comment="via 192.168.88.20 TV" list=WG-Country-Dest
add address=159.224.176.65 comment="via 192.168.88.20 cams" list=\
    WG-Country-Dest
/ip firewall filter
add action=add-src-to-address-list address-list=DoS address-list-timeout=1d \
    chain=forward comment="Trap for input DoS (single IP)" connection-limit=\
    20,32 connection-nat-state=dstnat in-interface-list=WAN src-address-list=\
    !NotTrapIP
add action=add-src-to-address-list address-list=DoS address-list-timeout=1d \
    chain=forward comment="Trap for input DDoS (multiple IP)" \
    connection-limit=100,24 connection-nat-state=dstnat in-interface-list=WAN \
    src-address-list=!NotTrapIP
add action=add-src-to-address-list address-list=TrapIP address-list-timeout=\
    1d chain=input comment="Trap for input port scanning" in-interface-list=\
    WAN protocol=tcp psd=10,10s,3,1 src-address-list=!NotTrapIP
add action=add-src-to-address-list address-list=TrapIP address-list-timeout=\
    1d chain=input comment="Trap for input TCP traffic (HTTP/HTTPS)" \
    connection-nat-state=!dstnat dst-port=80,443 in-interface-list=WAN \
    protocol=tcp src-address-list=!NotTrapIP
add action=add-src-to-address-list address-list=TrapIP address-list-timeout=\
    1d chain=input comment="Trap for input TCP traffic (SSH/Telnet/SSH/LDAP/SM\
    B/RDP/IAX/SIP/SIP/Winbox)" connection-nat-state=!dstnat dst-port=\
    22,23,202,389,445,3389,4569,5060,5061,8291 in-interface-list=WAN \
    protocol=tcp src-address-list=!NotTrapIP
add action=add-src-to-address-list address-list=TrapIP address-list-timeout=\
    1d chain=input comment=\
    "Trap for input UDP traffic (SNMP/LDAP/IAX/SIP/SIP)" \
    connection-nat-state=!dstnat dst-port=161,389,4569,5060,5061 \
    in-interface-list=WAN protocol=udp src-address-list=!NotTrapIP
add action=accept chain=input comment="Allow ICMP" in-interface-list=WAN \
    protocol=icmp src-address-list=PingAllowList
add action=accept chain=input comment="Allow Winbox from 1515" dst-port=8291 \
    in-interface=ether5 protocol=tcp
add action=accept chain=input comment="Allow WG" dst-port=51820 \
    in-interface-list=WAN protocol=udp
add action=accept chain=input comment=UnblockCapsman dst-address-type=local \
    src-address-type=local
add action=accept chain=output comment="Allow local out CAPWAP 5246,5247" \
    out-interface-list=!WAN port=5246,5247 protocol=udp
add action=accept chain=input comment="Allow local in CAPWAP 5246,5247" \
    in-interface-list=!WAN port=5246,5247 protocol=udp
add action=accept chain=forward comment="Allow HTTP/S to nginx" dst-port=\
    80,443 in-interface=ether1 log-prefix=nginx protocol=tcp \
    src-address-list=NotTrapIP
add action=drop chain=input comment="Deny input invalid" connection-state=\
    invalid
add action=drop chain=forward comment="Deny forward invalid" \
    connection-state=invalid
add action=accept chain=input comment="Allow established,related,untracked" \
    connection-state=established,related,untracked
add action=accept chain=forward comment=\
    "Allow forward established,related,untracked" connection-state=\
    established,related,untracked
add action=accept chain=forward comment=\
    "Access to Internet from local network" src-address-list=InetAllowList
add action=accept chain=input comment="Access to Internet from local network" \
    src-address-list=InetAllowList
add action=accept chain=input dst-port=33901 in-interface-list=WAN protocol=\
    tcp src-address-list=secured
add action=accept chain=input src-address-type=local
add action=add-src-to-address-list address-list=knock1 address-list-timeout=\
    2m chain=input comment=PK1 connection-state=new dst-port=2387 \
    in-interface-list=WAN protocol=tcp src-address-list=!secured tcp-flags=\
    syn
add action=add-src-to-address-list address-list=knock2 address-list-timeout=\
    2m chain=input comment=PK2 connection-state=new dst-port=8762 \
    in-interface-list=WAN protocol=tcp src-address-list=knock1 tcp-flags=syn
add action=add-src-to-address-list address-list=secured address-list-timeout=\
    30m chain=input comment=PK3 connection-state=new dst-port=4394 \
    in-interface-list=WAN protocol=tcp src-address-list=knock2 tcp-flags=syn
add action=drop chain=input comment="PK DROP" dst-port=2387,8762,4394 \
    in-interface-list=WAN protocol=tcp
add action=accept chain=forward comment=\
    "Allow SSH dstnat to Centurion after knocking" connection-nat-state=\
    dstnat dst-address=172.18.2.10 dst-port=22 in-interface-list=WAN \
    protocol=tcp src-address-list=secured
add action=accept chain=input comment=Allow-Country-LAN-to-router \
    in-interface-list=WG src-address=172.18.3.0/24
add action=accept chain=input comment="WG clients to router" \
    in-interface-list=WG src-address=192.168.90.0/24
add action=drop chain=input comment="DROP ALL NOT LAN" in-interface-list=!LAN
add action=accept chain=forward comment=\
    "Country cAP to selected home networks" dst-address-list=WG-Country-Dest \
    in-interface-list=WG src-address=192.168.90.10
add action=accept chain=forward comment=\
    "Country LAN to selected home networks" dst-address-list=WG-Country-Dest \
    in-interface-list=WG src-address=172.18.3.0/24
add action=drop chain=forward comment="DROP ALL NOT LAN" in-interface-list=\
    !LAN
/ip firewall nat
add action=src-nat chain=srcnat comment=Inet_via_Triolan out-interface=ether1 \
    src-address-list=InetAllowList to-addresses=159.224.176.54
add action=src-nat chain=srcnat comment=Inet_via_1515 out-interface=ether5 \
    src-address-list=InetAllowList to-addresses=192.168.88.50
add action=dst-nat chain=dstnat disabled=yes dst-port=8291 protocol=tcp \
    src-address=91.123.158.14 to-addresses=172.18.2.1 to-ports=8291
add action=dst-nat chain=dstnat comment="HTTP/S to docker" dst-port=80,443 \
    in-interface=ether1 log=yes log-prefix=1 protocol=tcp src-address-list=\
    NotTrapIP to-addresses=172.18.2.10
add action=masquerade chain=srcnat comment="local HTTP/S to docker" \
    dst-address-list=docker dst-port=80,443 protocol=tcp src-address-list=\
    vlan1
add action=dst-nat chain=dstnat comment="local HTTP/S to docker" \
    dst-address-list=public_ip dst-port=80,443 protocol=tcp src-address-list=\
    vlan1 to-addresses=172.18.2.10
add action=dst-nat chain=dstnat comment="DNS to docker" dst-port=53 \
    in-interface=ether1 protocol=udp to-addresses=172.18.2.15 to-ports=53
add action=dst-nat chain=dstnat comment="WG to docker external 51830" \
    dst-port=51830 in-interface=ether1 protocol=udp to-addresses=172.18.2.10 \
    to-ports=123
add action=dst-nat chain=dstnat comment="OpenVPN to docker" dst-port=1194 \
    in-interface=ether1 protocol=udp to-addresses=172.18.2.10 to-ports=1194
add action=dst-nat chain=dstnat comment="SSH to Centurion" dst-port=39901 \
    in-interface=ether1 protocol=tcp src-address-list=secured to-addresses=\
    172.18.2.10 to-ports=22
add action=dst-nat chain=dstnat comment="SSH to Lenovo" dst-port=3990 \
    in-interface=ether1 protocol=tcp src-address-list=NotTrapIP to-addresses=\
    172.18.2.40 to-ports=3990
add action=src-nat chain=srcnat comment=Country-WG-via-1515 out-interface=\
    ether5 src-address=172.18.3.0/24 to-addresses=192.168.88.50
/ip firewall raw
add action=accept chain=prerouting comment=\
    "Allow WireGuard before TrapIP raw drop" dst-port=51820 \
    in-interface-list=WAN protocol=udp
add action=drop chain=prerouting comment="Drop IP from list TrapIP" \
    src-address-list=TrapIP
/ip firewall service-port
set ftp disabled=yes
set tftp disabled=yes
set h323 disabled=yes
set sip disabled=yes
set pptp disabled=yes
/ip route
add check-gateway=ping comment=WAN_Triolan disabled=no distance=1 \
    dst-address=0.0.0.0/0 gateway=159.224.176.254 routing-table=main scope=30 \
    target-scope=10
add check-gateway=arp comment=WAN_1515 disabled=no distance=2 dst-address=\
    0.0.0.0/0 gateway=192.168.88.20 routing-table=main scope=30 target-scope=\
    10
add comment=TV disabled=no distance=1 dst-address=91.123.144.16/32 gateway=\
    192.168.88.20 routing-table=main scope=30 target-scope=10
add comment="TV infra" disabled=no distance=1 dst-address=193.151.252.0/22 \
    gateway=192.168.88.20 routing-table=main scope=30 target-scope=10
add comment="force dns via triolan" disabled=no distance=1 dst-address=\
    8.8.4.4/32 gateway=ether1 routing-table=main scope=30 target-scope=10
add comment=cams disabled=no dst-address=159.224.176.65/32 gateway=\
    192.168.88.20 routing-table=main
add disabled=no dst-address=192.168.101.0/24 gateway=192.168.88.20 \
    routing-table=main
add comment="Country LAN via WireGuard" dst-address=172.18.3.0/24 gateway=\
    wg-home
/ip service
set ftp disabled=yes
set ssh available-from=172.18.2.0/24,172.18.3.0/24
set telnet disabled=yes
set www available-from=172.18.2.0/24
set winbox available-from="172.18.2.0/24,172.18.3.0/24,192.168.88.0/24,91.231.\
    190.48/32,91.123.158.14/32"
set api disabled=yes
set api-ssl disabled=yes
/routing rule
add action=unreachable disabled=no dst-address=8.8.4.4/32 !realm src-address=\
    192.168.88.20/32
/system clock
set time-zone-name=Europe/Kiev
/system identity
set name=entrance.home
/system ntp client
set enabled=yes
/system ntp client servers
add address=ntp.time.in.ua
add address=ntp2.time.in.ua
/tool mac-server
set allowed-interface-list=LAN
/tool mac-server mac-winbox
set allowed-interface-list=LAN
/tool netwatch
add comment="check dns via trional / set routing" disabled=yes down-script="/i\
    p route set [find comment=\"WAN_Triolan\"] disabled=yes\r\
    \n/ip route set [find comment=\"WAN_1515\"] disabled=no" host=8.8.4.4 \
    http-codes="" interval=10s test-script="" type=simple up-script="/ip route\
    \_set [find comment=\"WAN_Triolan\"] disabled=no\r\
    \n/ip route set [find comment=\"WAN_1515\"] disabled=yes"
