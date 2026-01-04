#!/bin/bash
while [ "$( who | wc -l)" -eq 0 ]; do
	sleep 2
done

wall "
        #Architecture: $(uname -a)
        #CPU physical : $(lscpu | grep "Socket(s)" | awk '{print($2)}')
        #vCPU : $(lscpu | grep -m1 "CPU(s):" | awk '{print($2)}')
        #Memory Usage: $(free -m | grep "Mem" | awk '{printf "%d/%dMB (%.2f%%)", ($2-$7), $2, (($2-$7)/$2)*100}')
        #Disk Usage: $(df -m | awk '/^\/dev\/mapper/ {u+=$3; t+=$2} END {printf "%d/%dGb (%d%%)", u, t/1024, (t>0?u*100/t:0)}')
        #CPU load: $(vmstat 1 2  | tail -1 | awk '{printf (100 - $15)}')%
        #Last boot: $(who -b | awk '{printf $3 " " $4 "\n"}')
        #LVM use: $(lsblk -o TYPE | grep -q lvm && echo "yes" || echo "no")
        #Connections TCP : $(ss -ta | grep ESTAB | wc -l) ESTABLISHED
        #User log: $( who | awk '{print $1}' | sort -u | wc -l)
        #Network: IP $(hostname -I) ($(ip a | awk '/link\/ether/ {print $2}'))
        #Sudo : $(journalctl -q _COMM=sudo | grep "COMMAND" | wc -l) cmd
"
