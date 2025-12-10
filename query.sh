#!/bin/bash
#read -p "Enter UUID: " PARAM; \

if [ -z "$1" ]
  then
    echo "No arguments supplied"; \
    echo -e "Usage: query.sh \033[4mPATTERNS\033[0m"; \
    echo -e "eg. query.sh dm-uuid-mpath-35000cca2c059a8c4"; \
    exit 1; \
fi

PARAM="$(echo $1)" \
PARAM="$(echo "${PARAM}" | sed 's/\//\\\//g')" ; \
ALL_DISK_STORCLI="$(/d/sw/3ware/storcli/opt/MegaRAID/storcli/storcli64 /call show all)"; \
MULTIPATH_L="$(multipath -l)"; \
LSBLK_O="$(lsblk -o name,serial)"; \
JBOD="$(echo ; ls /dev/disk/by-id/ | grep dm-uuid-mpath | sed 's/dm-uuid-mpath-//g'| \
while read line ; do echo "dm-uuid-mpath-$line" ; echo "${MULTIPATH_L}" | sed -n "/$line/,/\`- /p" | grep sd | awk '{ print $3 }'| \
while read line ; do echo "${LSBLK_O}" | grep "$line "; done ; \
echo "${MULTIPATH_L}" | sed -n "/$line/,/\`- /p" | grep sd | awk '{ print $3 }' | head -1 | while read line ; do  echo "${LSBLK_O}" | grep "$line " | awk '{ print $2 }' | \
while read line ; do  echo "${ALL_DISK_STORCLI}"| grep $line -A 1 | grep WWN | head -1 ; echo "${ALL_DISK_STORCLI}"| grep $line -B 5 | grep attributes | sed 's/ Device attributes ://g' ; done; \
done ; echo  ; done; )"; \
echo ; echo -e "$( echo -e "${JBOD}\n" | grep $PARAM | uniq | \
while read line ; do  line="$(echo "${line}" | sed 's/\//\\\//g')" ; echo -e "${JBOD}\n" | tac | sed -n "/$line$/,/^$/p" | tail -n +2 | tac ; echo -e "${JBOD}\n" | sed -n "/$line$/,/^$/p" ;  done;  )" | \
grep "dm-uuid" | uniq | while read line ; do echo -e "${JBOD}\n" | sed -n "/$line$/,/^$/p" ;  done; 