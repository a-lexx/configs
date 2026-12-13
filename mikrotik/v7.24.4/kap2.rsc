
# device: kap2
# ros: 7.24.4
# date: 2026-09-18

# 2026-09-18 22:22:30 by RouterOS 7.24.4
# software id = 5ZT0-LNVR
#
# model = RBcAPL-2nD
# serial number = 792E071017C8
/interface bridge
add admin-mac=64:D1:54:F7:8D:A1 auto-mac=no comment=defconf name=bridge1 \
    port-cost-mode=short
/interface ethernet
set [ find default-name=ether1 ] advertise="10M-baseT-half,10M-baseT-full,100M\
    -baseT-half,100M-baseT-full,1G-baseT-half,1G-baseT-full"
/interface wireless
# managed by CAPsMAN
# channel: 2472/20/gn(20dBm), SSID: Kovalyn_2.4, CAPsMAN forwarding
set [ find default-name=wlan1 ] antenna-gain=0 band=2ghz-b/g/n channel-width=\
    20/40mhz-Ce country=no_country_set distance=indoors frequency=auto \
    frequency-mode=manual-txpower mode=ap-bridge ssid=MikroTik-F78DA2 \
    station-roaming=enabled wireless-protocol=802.11
/interface lte apn
set [ find default=yes ] ip-type=ipv4 use-network-apn=no
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/interface bridge port
add bridge=bridge1 comment=defconf hw=no ingress-filtering=no interface=\
    ether1 internal-path-cost=10 path-cost=10
add bridge=bridge1 comment=defconf ingress-filtering=no interface=wlan1 \
    internal-path-cost=10 path-cost=10
/ip firewall connection tracking
set udp-timeout=10s
/ip settings
set max-neighbor-entries=8192
/ipv6 settings
set disable-ipv6=yes max-neighbor-entries=8192
/interface ovpn-server server
add auth=sha1,md5 mac-address=FE:E0:49:E6:F9:16 name=ovpn-server1
/interface wireless cap
# 
set bridge=bridge1 caps-man-addresses=172.18.3.1 enabled=yes interfaces=wlan1
/ip dhcp-client
add comment=defconf interface=bridge1 name=client1
/ip ipsec profile
set [ find default=yes ] dpd-interval=2m dpd-maximum-failures=5
/ipv6 nd
# automatic dns option advertising is not started, re-apply dns config
set [ find default=yes ] advertise-dns=yes
/routing bfd configuration
add disabled=no interfaces=all min-rx=200ms min-tx=200ms multiplier=5
/system clock
set time-zone-name=Europe/Kyiv
/system identity
set name=cap-1floor.home
/system ntp client
set enabled=yes
/system ntp client servers
add address=ntp.time.in.ua
add address=ntp2.time.in.ua
add address=pool.ntp.org
