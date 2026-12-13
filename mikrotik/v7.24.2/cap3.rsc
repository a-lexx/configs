
# device: cap3
# ros: 7.24.2
# date: 2026-09-06

# 2026-09-06 16:25:54 by RouterOS 7.24.2
# software id = M5Y4-QJSY
#
# model = RBcAPGi-5acD2nD
# serial number = E2810E00230F
/interface bridge
add name=bridge1 port-cost-mode=short
/interface wifi
# managed by CAPsMAN 172.18.2.1, traffic processing on CAP
# mode: AP, SSID: 1519_2.4, channel: 2412/n/Ce
set [ find default-name=wifi1 ] configuration.manager=capsman .mode=ap \
    disabled=no
# managed by CAPsMAN 172.18.2.1, traffic processing on CAP
# mode: AP, SSID: 1519, channel: 5805/ac/eeeC
set [ find default-name=wifi2 ] configuration.manager=capsman .mode=ap \
    disabled=no
/interface list
add name=WAN
add name=LAN
/interface wifi datapath
add bridge=bridge1 disabled=no name=datapath1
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
add bridge=bridge1 interface=wifi1 internal-path-cost=10 path-cost=10
add bridge=bridge1 interface=wifi2 internal-path-cost=10 path-cost=10
/ip firewall connection tracking
set udp-timeout=10s
/interface list member
add interface=ether1 list=WAN
add interface=ether2 list=LAN
add interface=*4 list=LAN
add interface=*3 list=LAN
/interface ovpn-server server
add mac-address=FE:1A:52:E4:73:77 name=ovpn-server1
/interface wifi cap
set caps-man-addresses=172.18.2.1 enabled=yes slaves-datapath=datapath1
/ip address
add address=172.18.2.3/24 interface=ether1 network=172.18.2.0
/ip dns
set servers=172.18.2.10,172.18.2.1
/ip ipsec profile
set [ find default=yes ] dpd-interval=2m dpd-maximum-failures=5
/ip route
add disabled=no distance=1 dst-address=0.0.0.0/0 gateway=172.18.2.1 pref-src=\
    "" routing-table=main scope=30 target-scope=10
/ipv6 nd
# automatic dns option advertising is not started, re-apply dns config
set [ find default=yes ] advertise-dns=yes
/system clock
set time-zone-name=Europe/Kiev
/system identity
set name=bedroom.home
/system ntp client
set enabled=yes
/system ntp client servers
add address=ntp.time.in.ua
add address=ntp2.time.in.ua
/system scheduler
add comment=dark-mode !days disabled=yes interval=12h name=dark-mode \
    on-event="/system/script/run dark-mode" policy=read,write,policy,test \
    start-date=2022-10-27 start-time=21:00:00
/system watchdog
set watch-address=172.18.2.1
