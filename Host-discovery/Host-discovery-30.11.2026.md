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

## Info (nmap)

## Übung  2.4 (Host Discovery)

## Übung  2.4 (Host Discovery)

## Übung  2.5 (Host Discovery mit ARP)

## Übung  2.6 (Alternativen)

## Übung  2.7 (Firewall)