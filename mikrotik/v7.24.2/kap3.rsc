
# device: kap3
# ros: 7.24.2
# date: 2026-09-06

# 2026-09-06 16:25:54 by RouterOS 7.24.2
# software id = 60N6-GUN1
#
# model = RBcAPGi-5acD2nD
# serial number = BECD0B24597A
/interface bridge
add name=bridge1 port-cost-mode=short
/interface wireless
# managed by CAPsMAN
# channel: 2472/20/gn(18dBm), SSID: Kovalyn_2.4, CAPsMAN forwarding
set [ find default-name=wlan1 ] ssid=MikroTik
# managed by CAPsMAN
# channel: 5220/20-eeCe/ac/P(17dBm), SSID: Kovalyn, CAPsMAN forwarding
set [ find default-name=wlan2 ] ssid=MikroTik
/interface list
add name=WAN
add name=LAN
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip smb users
set [ find default=yes ] disabled=yes
/system script
add comment=defconf dont-require-permissions=no name=dark-mode owner=*sys \
    policy=read,write,policy,test source="   :if ([system leds settings get al\
    l-leds-off] = \"never\") do={\
    \n     /system leds settings set all-leds-off=immediate \
    \n   } else={\
    \n     /system leds settings set all-leds-off=never \
    \n   }"
/interface bridge port
add bridge=bridge1 interface=ether1 internal-path-cost=10 path-cost=10
add bridge=bridge1 interface=ether2 internal-path-cost=10 path-cost=10
add bridge=bridge1 interface=wlan2 internal-path-cost=10 path-cost=10
add bridge=bridge1 interface=wlan1 internal-path-cost=10 path-cost=10
/ip firewall connection tracking
set udp-timeout=10s
/interface list member
add interface=ether1 list=WAN
add interface=ether2 list=LAN
add interface=wlan2 list=LAN
add interface=wlan1 list=LAN
/interface ovpn-server server
add mac-address=FE:45:DF:07:01:F2 name=ovpn-server1
/interface wireless cap
# 
set bridge=bridge1 caps-man-addresses=172.18.3.1 enabled=yes interfaces=\
    wlan2,wlan1
/ip dhcp-client
add comment=defconf interface=bridge1 name=client1
/ip ipsec profile
set [ find default=yes ] dpd-interval=2m dpd-maximum-failures=5
/ipv6 nd
# automatic dns option advertising is not started, re-apply dns config
set [ find default=yes ] advertise-dns=yes
/system clock
set time-zone-name=Europe/Kyiv
/system identity
set name=cap-2floor.home
/system ntp client
set enabled=yes
/system ntp client servers
add address=ntp.time.in.ua
add address=ntp2.time.in.ua
/system scheduler
add comment=dark-mode !days disabled=yes interval=12h name=dark-mode \
    on-event="/system/script/run dark-mode" policy=read,write,policy,test \
    start-date=2022-10-26 start-time=21:00:00
