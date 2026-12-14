# Host Discovery

Name: Enrico Weiser

Klasse: 4AHITS

Fach: ITSE

Aufgabenstellung: https://www.franzmatejka.at/htl/doc/ITSI_4/itsi4-lab/01_pingscan.html

## Vorbereitung
### Kali VM
- Hostname: kali
- IP-Adresse: 192.168.10.51

![kali config](kalivm-conf.png)

### Metasploitable VM
- Hostname: metasploitable
- IP-Adresse: 192.168.10.53

![metasploitable config](metasploitablevm-conf.png)


## Übung 2.1 (ping)
Quelle: https://www.w3schools.com/bash/bash_ping.php

**Syntax**
``ping hostname``

**Options**
- -c: Bestimmte Anzahl an ping Requests senden
- -i: Delay zwischen den einzelnen Packets
- -t: TTL Feld manuell setzen
- -q: nur die Endauswertung anzeigen
- -s: Packetgröße in Bytes 

## Übung 2.2 (ping-Skript)

````sh 
#!/bin/bash

# 1. 
if [ -z "$1" ]; then
    echo "Syntax: $0 <Subnetz> (z.B. $0 192.168.0)"
    exit 1
fi


SUBNET=$1

#2. 
for host in {1..254}; do
    IP="$SUBNET.$host"

    if ping -c 1 -W 1 "$IP" &>/dev/null; then
        echo "Host $IP gefunden"
    fi
done
````

1.  Mit if und -z überprüfen ob ein Subnetz übergeben wurde, wenn nicht dann syntax ausgeben und exit.
2. Weil wir ein /24 Subnetz annehmen haben wir 254 IP-Adressen die wir pingen müssen (256-2 wegen Netzwerkadresse und Broadcast).


## Übung  2.3 (ping-Skript – Erweiterungen)
nicht gemacht (technische Probleme)

## Info (nmap)
nicht gemacht (technische Probleme)

## Übung  2.4 (Host Discovery)

Recherche: https://nmap.org/book/man-host-discovery.html

Befehl für den Ping-Scan mit Nmap: ``nmap -sn 192.168.16.0/24``
- ``-sn`` steht für **no Port scan**, dabei werden die aktiven Hosts im Netzwerk ermittelt, ohne dass die Ports der Hosts gescannt werden.

````sh
┌──(kali㉿kali)-[~]
└─$ nmap -sn 192.168.16.0/24
Starting Nmap 7.99 ( https://nmap.org ) at 2026-12-14 04:17 -0500
Nmap scan report for 192.168.16.50
Host is up (0.00018s latency).
MAC Address: 00:E0:4C:68:07:15 (Realtek Semiconductor)
Nmap scan report for 192.168.16.52
Host is up (0.00047s latency).
MAC Address: 00:0C:29:DC:FD:3E (VMware)
Nmap scan report for 192.168.16.254
Host is up (0.00040s latency).
MAC Address: 1C:DF:0F:CA:41:01 (Cisco Systems)
Nmap scan report for 192.168.16.51
Host is up.
Nmap done: 256 IP addresses (4 hosts up) scanned in 7.22 seconds                                                                      
┌──(kali㉿kali)-[~]
└─$ 
````
Host 1 (Labor PC / VM Host)
- 192.168.16.50
- 00:E0:4C:68:07:15
- 0.00018s Latency
- Realtek Semiconductor

Host 2 (Metasploitable VM)
- 192.168.16.52
- 00:0C:29:DC:FD:3E
- 0.00047s Latency
- VMware

Host 3 (Kali VM)
- 192.168.16.51
- Keine MAC ermittelt, wahrscheinlich weil es die eigene IP-Adresse ist.
- 0.00040s Latency
- VMware

Die Ausgabe zeigt uns wie lang der Host zum antworten braucht anhand des Latency wertes. 

Der Hersteller des Netzwerkadapters wird ermittelt anhand des OUI (Organizationally Unique Identifier) Teil der MAC-Adresse.

## Übung  2.5 (Host Discovery mit ARP)

Auf metasploitable: ``$ sudo sysctl -w net.ipv4.icmp_echo_ignore_all=1``


### Überprüfe von Kali aus mit ping, ob Metasploitable erreichbar ist.
````sh
┌──(kali㉿kali)-[~]
└─$ ping 192.168.16.52
PING 192.168.16.52 (192.168.16.52) 56(84) bytes of data.
^X^C
--- 192.168.16.52 ping statistics ---
87 packets transmitted, 0 received, 100% packet loss, time 88019ms

                                                                             
┌──(kali㉿kali)-[~]
└─$ 

````

- Nein, Metasploitable ist nicht mehr erreichbar, da es jetzt ICMP Echo Requests ignoriert

### Führe sudo nmap -sn <Subnetz> aus. Wird Metasploitable gefunden?

````
┌──(kali㉿kali)-[~]
└─$ sudo nmap -sn 192.168.16.0/24          
[sudo] password for kali: 
Starting Nmap 7.99 ( https://nmap.org ) at 2026-12-14 04:56 -0500
Nmap scan report for 192.168.16.50
Host is up (0.000064s latency).
MAC Address: 00:E0:4C:68:07:15 (Realtek Semiconductor)
Nmap scan report for 192.168.16.52
Host is up (0.00082s latency).
MAC Address: 00:0C:29:DC:FD:3E (VMware)
Nmap scan report for 192.168.16.254
Host is up (0.00042s latency).
MAC Address: 1C:DF:0F:CA:41:01 (Cisco Systems)
Nmap scan report for 192.168.16.51
Host is up.
Nmap done: 256 IP addresses (4 hosts up) scanned in 7.50 seconds
                                                                             
┌──(kali㉿kali)-[~]
└─$  
┌──(kali㉿kali)-[~]
└─$ sudo nmap -sn 192.168.16.0/24          
[sudo] password for kali: 
Starting Nmap 7.99 ( https://nmap.org ) at 2026-12-14 04:56 -0500
Nmap scan report for 192.168.16.50
Host is up (0.000064s latency).
MAC Address: 00:E0:4C:68:07:15 (Realtek Semiconductor)
Nmap scan report for 192.168.16.52
Host is up (0.00082s latency).
MAC Address: 00:0C:29:DC:FD:3E (VMware)
Nmap scan report for 192.168.16.254
Host is up (0.00042s latency).
MAC Address: 1C:DF:0F:CA:41:01 (Cisco Systems)
Nmap scan report for 192.168.16.51
Host is up.
Nmap done: 256 IP addresses (4 hosts up) scanned in 7.50 seconds
                                                                             
┌──(kali㉿kali)-[~]
└─$  
````
- Ja wird es, weil nmap ARP nutzt und ping ICMP.

### Zeichne den Scan mit Wireshark auf. Welche Pakete verschickt nmap?
![namp_scan_wireshark_cap_ohne_sudo](image-1.png)
- Man sieht wie Nmap ARP Broadcasts sendet, einen für jede IP-Adresse im Subnetz.




### Wiederhole den Scan ohne sudo und vergleiche die verschickten Pakete.
![nmap_scan_wireshark_cap](image.png)
- Es scheint als ob kein Unterschied zwischen sudo und normalem User besteht. 

### Erkläre, warum nmap den Host trotz ignorierter Pings findet.
Weil Nmap ARP Requests verwendet um zu prüfen ob die Hosts verfügbar sind.


## Übung  2.6 (Alternativen)

### Netdiscover
- https://sourceforge.net/projects/netdiscover/
- Erkennt Hosts durch mitlesen des Traffics

### fping
- https://www.fping.org/
- Nutzt ping, ist aber performanter weil es mehrere Hosts gleichzeitig pingt.

## ip neigh
- Zeigt aktuellen ARP table an, kann alle Hosts beinhalten, muss aber nicht sein

## arp-scan
- https://github.com/royhills/arp-scan
- Erkennt Hosts durch Arp Requests wie nmap / arping

## Übung  2.7 (Firewall)
Recherchiere, welche Verteidigungsmöglichkeiten es gegen einen Ping-Scan gibt, wenn dieser mit dem ping-Tool ausgeführt wird. Wie könnte ein Angreifer dies wiederum umgehen?

- Indem man ICMP Echo Requests (typ 8) oder ICMP Echo Replies (type 0) in nftables, iptables, ufw oder einer anderen Firewall blockiert (DROP)
- Wenn man REJECT anstatt DROP nutzt, weiß der Angreifer trotzdem das der Host existiert, weil eine Destination Unreachable Antwort gesendet wird.