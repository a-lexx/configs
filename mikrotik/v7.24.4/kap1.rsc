
# device: kap1
# ros: 7.24.4
# date: 2026-09-18

# 2026-09-18 22:22:30 by RouterOS 7.24.4
# software id = FE3U-D84W
#
# model = RBD52G-5HacD2HnD-TCr2
# serial number = 939208928B82
/caps-man channel
add band=2ghz-g/n control-channel-width=20mhz extension-channel=disabled \
    frequency=2462,2472,2442,2452 name=Kovalyn_2.4 reselect-interval=1d \
    tx-power=20
add band=5ghz-a/n/ac frequency=5200,5220,5320,5500,5640,5765 name=Kovalyn \
    reselect-interval=1d save-selected=yes skip-dfs-channels=no tx-power=20
/interface bridge
add name=bridge1 port-cost-mode=short
/interface ethernet
set [ find default-name=ether1 ] comment=isp
set [ find default-name=ether2 ] comment=cap3
set [ find default-name=ether3 ] comment=cap2
set [ find default-name=ether4 ] comment=kitchen
set [ find default-name=ether5 ] disabled=yes
/interface wireless
# managed by CAPsMAN
# channel: 2462/20/gn(17dBm), SSID: Kovalyn_2.4, CAPsMAN forwarding
set [ find default-name=wlan1 ] country=ukraine mode=ap-bridge ssid=root \
    wireless-protocol=802.11
# managed by CAPsMAN
# channel: 5320/20-eeeC/ac/DP(17dBm), SSID: Kovalyn, CAPsMAN forwarding
set [ find default-name=wlan2 ] country=ukraine frequency=5240 mode=ap-bridge \
    ssid=1519 wireless-protocol=802.11
/interface wireguard
add comment="Tunnel to entrance.home" listen-port=51820 mtu=1420 name=wg-home
/caps-man datapath
add bridge=bridge1 client-to-client-forwarding=yes local-forwarding=no name=\
    datapath1
/caps-man security
add authentication-types=wpa2-psk comment="My family password" encryption=\
    aes-ccm group-encryption=aes-ccm name=security1
add authentication-types=wpa2-psk comment=2.4hz_password encryption=aes-ccm \
    name=easy
/caps-man configuration
add channel=Kovalyn channel.skip-dfs-channels=no country=ukraine datapath=\
    datapath1 distance=indoors installation=indoor mode=ap name=cfg_5G \
    rx-chains=0,1,2 security=security1 ssid=Kovalyn tx-chains=0,1,2
add channel=Kovalyn_2.4 country=ukraine datapath=datapath1 installation=\
    indoor mode=ap name=cfg_2.4G rx-chains=0,1 security=security1 ssid=\
    Kovalyn_2.4 tx-chains=0,1,2
/caps-man interface
add configuration=cfg_2.4G disabled=no l2mtu=1600 mac-address=\
    2C:C8:1B:59:A6:18 master-interface=none name=cap1 radio-mac=\
    2C:C8:1B:59:A6:18 radio-name=2CC81B59A618
add configuration=cfg_5G disabled=no l2mtu=1600 mac-address=2C:C8:1B:59:A6:19 \
    master-interface=none name=cap2 radio-mac=2C:C8:1B:59:A6:19 radio-name=\
    2CC81B59A619
/interface list
add name=WAN
add name=LAN
/interface wireless security-profiles
set [ find default=yes ] authentication-types=wpa-psk,wpa2-psk mode=\
    dynamic-keys supplicant-identity=MikroTik
/ip pool
add name=dhcp ranges=172.18.3.100-172.18.3.120
/ip dhcp-server
add address-pool=dhcp interface=bridge1 lease-time=10m name=dhcp1
/ip smb users
set [ find default=yes ] disabled=yes
/routing table
add disabled=no fib name=1515
/system script
add dont-require-permissions=no name=watch_peer owner=ok policy=\
    read,write,test source=":local tgToken \"<TG_TOKEN>\
    smochdu6dNa2g\";\
    \n:local tgChatId \"-5141623782\";\
    \n:local pingHost \"172.18.3.3\";\
    \n:local schedName \"watch_peer\";\
    \n\
    \n:local sid [/system scheduler find name=\$schedName];\
    \n:local c [/system scheduler get \$sid comment];\
    \n\
    \n:local nowTime [/system clock get time];\
    \n\
    \n# current state from ping\
    \n:local received [/ping \$pingHost count=3];\
    \n:local cur \"down\";\
    \n:if (\$received > 0) do={ :set cur \"up\"; }\
    \n\
    \n# parse prev state from comment: \"state=up;ts=12:34:56;\"\
    \n:local prev \"\";\
    \n:local pState [:find \$c \"state=\"];\
    \n:if (\$pState != nil) do={\
    \n  :local from (\$pState + 6);\
    \n  :local to [:find \$c \";\" \$from];\
    \n  :if (\$to = nil) do={ :set to [:len \$c]; }\
    \n  :set prev [:pick \$c \$from \$to];\
    \n}\
    \n\
    \n# parse prev ts\
    \n:local prevTs \"\";\
    \n:local pTs [:find \$c \"ts=\"];\
    \n:if (\$pTs != nil) do={\
    \n  :local from (\$pTs + 3);\
    \n  :local to [:find \$c \";\" \$from];\
    \n  :if (\$to = nil) do={ :set to [:len \$c]; }\
    \n  :set prevTs [:pick \$c \$from \$to];\
    \n}\
    \n\
    \n# if no change -> do nothing\
    \n:if (\$cur = \$prev) do={ :return; }\
    \n\
    \n# helper: convert HH:MM:SS -> seconds (inline)\
    \n:local nowH [:tonum [:pick \$nowTime 0 2]];\
    \n:local nowM [:tonum [:pick \$nowTime 3 5]];\
    \n:local nowS [:tonum [:pick \$nowTime 6 8]];\
    \n:local nowSec (\$nowH*3600 + \$nowM*60 + \$nowS);\
    \n\
    \n:local prevSec 0;\
    \n:if (\$prevTs != \"\") do={\
    \n  :local ph [:tonum [:pick \$prevTs 0 2]];\
    \n  :local pm [:tonum [:pick \$prevTs 3 5]];\
    \n  :local ps [:tonum [:pick \$prevTs 6 8]];\
    \n  :set prevSec (\$ph*3600 + \$pm*60 + \$ps);\
    \n}\
    \n\
    \n:local durSec (\$nowSec - \$prevSec);\
    \n:if (\$durSec < 0) do={ :set durSec (\$durSec + 86400); }\
    \n\
    \n:local dh (\$durSec / 3600);\
    \n:local dm ((\$durSec % 3600) / 60);\
    \n:local ds (\$durSec % 60);\
    \n\
    \n:local dur (\$dh.\"h \".\$dm.\"m \".\$ds.\"s\");\
    \n\
    \n:local msg \"\";\
    \n:if (\$cur = \"down\") do={\
    \n  :set msg \"\D0\9A\D0\BE\D0\B2\D0\B0\D0\BB\D0\B8\D0\BD: \D0\B5\D0\BB\D0\
    \B5\D0\BA\D1\82\D1\80\D0\B8\D0\BA\D1\83 \D0\B2\D0\B8\D0\BC\D0\BA\D0\BD\D1\
    \83\D1\82\D0\BE\";\
    \n  :if (\$prev = \"up\" && \$prevTs != \"\") do={ :set msg (\$msg.\" (\D0\
    \B1\D1\83\D0\BB\D0\BE \D0\B7\D1\96 \D1\81\D0\B2\D1\96\D1\82\D0\BB\D0\BE\D0\
    \BC: \".\$dur.\")\"); }\
    \n}\
    \n:if (\$cur = \"up\") do={\
    \n  :set msg \"\D0\9A\D0\BE\D0\B2\D0\B0\D0\BB\D0\B8\D0\BD: \D0\B5\D0\BB\D0\
    \B5\D0\BA\D1\82\D1\80\D0\B8\D0\BA\D1\83 \D0\B2\D1\96\D0\B4\D0\BD\D0\BE\D0\
    \B2\D0\BB\D0\B5\D0\BD\D0\BE\";\
    \n  :if (\$prev = \"down\" && \$prevTs != \"\") do={ :set msg (\$msg.\" (\
    \D0\B1\D0\B5\D0\B7 \D1\81\D0\B2\D1\96\D1\82\D0\BB\D0\B0: \".\$dur.\")\"); \
    }\
    \n}\
    \n\
    \n# persist new state + timestamp in scheduler comment\
    \n/system scheduler set \$sid comment=(\"state=\".\$cur.\";ts=\".\$nowTime\
    .\";\");\
    \n\
    \n# send telegram (silent)\
    \n /tool fetch url=(\"https://api.telegram.org/bot\".\$tgToken.\"/sendMess\
    age\") mode=https keep-result=no \\\
    \n   http-method=post http-data=(\"chat_id=\".\$tgChatId.\"&disable_notifi\
    cation=true&text=\".\$msg);\
    \n"
/caps-man configuration
add channel.band=5ghz-n/ac .control-channel-width=20mhz .extension-channel=\
    XXXX country=ukraine datapath.client-to-client-forwarding=yes \
    .local-forwarding=yes name=cfg-5ghz-ac security=*3
add channel.band=5ghz-onlyn .control-channel-width=20mhz .extension-channel=\
    XX country=ukraine datapath.client-to-client-forwarding=yes \
    .local-forwarding=yes name=cfg-5ghz-an security=*3
/caps-man interface
add configuration=*3 disabled=no mac-address=00:00:00:00:00:00 \
    master-interface=none name=cap17 radio-mac=00:00:00:00:00:00 radio-name=\
    ""
/caps-man manager
set enabled=yes
/caps-man provisioning
add action=create-dynamic-enabled hw-supported-modes=b,gn \
    master-configuration=cfg_2.4G
add action=create-dynamic-enabled hw-supported-modes=an,ac \
    master-configuration=cfg_5G
add action=create-dynamic-enabled hw-supported-modes=ac master-configuration=\
    cfg-5ghz-ac name-format=prefix-identity name-prefix=5ghz-ac
add action=create-dynamic-enabled hw-supported-modes=an master-configuration=\
    cfg-5ghz-an name-format=prefix-identity name-prefix=5ghz-an
/interface bridge port
add bridge=bridge1 interface=ether2 internal-path-cost=10 path-cost=10
add bridge=bridge1 interface=ether3 internal-path-cost=10 path-cost=10
add bridge=bridge1 interface=ether4 internal-path-cost=10 path-cost=10
/ip firewall connection tracking
set udp-timeout=10s
/ip neighbor discovery-settings
set discover-interface-list=LAN
/ipv6 settings
set disable-ipv6=yes
/interface list member
add interface=ether1 list=WAN
add interface=bridge1 list=LAN
add interface=ether2 list=LAN
add interface=ether3 list=LAN
add interface=ether4 list=LAN
add interface=wg-home list=LAN
/interface ovpn-server server
add mac-address=FE:E5:31:96:7C:35 name=ovpn-server1
/interface wireguard peers
add allowed-address="192.168.90.1/32,172.18.2.0/24,192.168.101.0/24,193.151.25\
    2.0/22,91.123.144.16/32,159.224.176.65/32" comment=entrance.home \
    endpoint-address=hjw0akbbjg4.sn.mynetname.net endpoint-port=51820 \
    interface=wg-home name=peer1 persistent-keepalive=25s public-key=\
    "AvEvcP1IjFZ55+QY9Y6t1P/0Xk9zpX3ybSDrCz7VI0k="
/interface wireless cap
# 
set bridge=bridge1 caps-man-addresses=127.0.0.1 enabled=yes interfaces=\
    wlan1,wlan2
/ip address
add address=172.18.3.1/24 comment=lan interface=bridge1 network=172.18.3.0
add address=192.168.90.10/24 comment="Home WireGuard tunnel" interface=\
    wg-home network=192.168.90.0
/ip cloud
set ddns-enabled=yes
/ip dhcp-client
add disabled=yes interface=ether1 name=client1 use-peer-dns=no
add interface=ether1 name=client2
/ip dhcp-server lease
add address=172.18.3.40 client-id=1:80:32:53:8b:da:17 mac-address=\
    80:32:53:8B:DA:17 server=dhcp1
add address=172.18.3.2 comment="kap2 cap-1floor.home" mac-address=\
    64:D1:54:F7:8D:A1 server=dhcp1
add address=172.18.3.3 comment="kap3 cap-2floor.home" mac-address=\
    C4:AD:34:72:73:CB server=dhcp1
add address=172.18.3.10 client-id=1:c4:85:8:92:9f:46 comment=zenbook \
    mac-address=C4:85:08:92:9F:46 server=dhcp1
/ip dhcp-server network
add address=0.0.0.0/24 gateway=0.0.0.0 netmask=24
add address=172.18.3.0/24 caps-manager=172.18.3.1 comment=lan dns-server=\
    172.18.3.10,172.18.3.1,1.1.1.1 gateway=172.18.3.1 netmask=24 ntp-server=\
    172.18.3.1
/ip dns
set allow-remote-requests=yes servers=1.1.1.1,8.8.8.8
/ip firewall address-list
add address=159.224.176.54 comment=public_ip list=public_ip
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
add address=91.231.190.48 comment=ahilusua list=NotTrapIP
add address=91.242.197.5 comment=kovalyn list=NotTrapIP
add address=3.77.36.174 comment=sc-office list=NotTrapIP
add address=46.173.139.45 comment=pve list=NotTrapIP
add address=46.173.139.45 comment=pve list=PingAllowList
add address=172.18.3.0/24 comment="lan subnet" list=InetAllowList
add address=172.18.3.0/24 comment="lan subnet" list=vlan1
add address=172.18.3.0/24 comment="lan subnet" list=NotTrapIP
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
add action=accept chain=input comment="Allow WG" dst-port=51820 protocol=udp
add action=accept chain=output comment="Allow local out CAPWAP 5246,5247" \
    out-interface-list=!WAN port=5246,5247 protocol=udp
add action=accept chain=input comment="Allow local in CAPWAP 5246,5247" \
    in-interface-list=!WAN port=5246,5247 protocol=udp
add action=drop chain=input comment="Deny invalid" connection-state=invalid
add action=accept chain=input comment="Allow established,related,untracked" \
    connection-state=established,related,untracked
add action=accept chain=forward comment=\
    "Allow forward established,related,untracked" connection-state=\
    established,related,untracked
add action=accept chain=forward src-address-list=InetAllowList
add action=accept chain=input src-address-list=InetAllowList
add action=drop chain=input comment="DROP ALL NOT LAN" in-interface-list=!LAN
add action=add-src-to-address-list address-list=2387 address-list-timeout=30s \
    chain=input dst-port=888 in-interface-list=WAN protocol=tcp
add action=add-src-to-address-list address-list=8762 address-list-timeout=30s \
    chain=input dst-port=8762 in-interface-list=WAN protocol=tcp \
    src-address-list=2387
add action=add-src-to-address-list address-list=secured address-list-timeout=\
    30m chain=input dst-port=4394 in-interface-list=WAN protocol=tcp \
    src-address-list=8762
add action=accept chain=input in-interface-list=WAN src-address-list=secured
add action=accept chain=input comment=zabbix
/ip firewall nat
add action=src-nat chain=srcnat comment=Inet_via_Triolan disabled=yes \
    out-interface=ether1 src-address-list=InetAllowList to-addresses=\
    159.224.176.54
add action=masquerade chain=srcnat out-interface=ether1
/ip firewall raw
add action=drop chain=prerouting comment="Drop IP from list TrapIP" \
    src-address-list=TrapIP
/ip firewall service-port
set ftp disabled=yes
set tftp disabled=yes
set sip disabled=yes
set pptp disabled=yes
/ip ipsec profile
set [ find default=yes ] dpd-interval=2m dpd-maximum-failures=5
/ip kid-control
add name=kid1
/ip route
add comment="Home LAN via WireGuard" dst-address=172.18.2.0/24 gateway=\
    wg-home
add comment="Remote network via WireGuard" dst-address=192.168.101.0/24 \
    gateway=wg-home
add comment="TV infra via WireGuard" dst-address=193.151.252.0/22 gateway=\
    wg-home
add comment="TV via WireGuard" dst-address=91.123.144.16/32 gateway=wg-home
add comment="Cams via WireGuard" dst-address=159.224.176.65/32 gateway=\
    wg-home
/ip service
set ftp disabled=yes
set telnet disabled=yes
set api disabled=yes
set api-ssl disabled=yes
/ipv6 nd
# automatic dns option advertising is not started, re-apply dns config
set [ find default=yes ] advertise-dns=yes
/system clock
set time-zone-name=Europe/Kyiv
/system identity
set name=hap-2floor.home
/system logging
add topics=script,debug
add topics=fetch,debug
/system ntp client
set enabled=yes
/system ntp client servers
add address=ntp.time.in.ua
/system scheduler
add comment="state=up;ts=12:23:47;" !days interval=30s name=watch_peer \
    on-event="/system script run watch_peer" policy=read,write,policy,test \
    start-time=startup
/tool e-mail
set certificate-verification=no from=mikrotik server=10.0.3.10 tls=starttls
/tool mac-server
set allowed-interface-list=LAN
/tool mac-server mac-winbox
set allowed-interface-list=LAN
