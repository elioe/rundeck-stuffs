#!/usr/bin/bash
# infoPrePost: collects a snapshot of a Solaris 10/11 server before and after
# a change window (kernel, boot disks, filesystems, SVM/ZFS, SAN/HBA, memory,
# CPU, network, SMF services, NTP, cluster, zones, LDoms, Java/Oracle processes,
# key /etc files) into /var/tmp/infoPrePost_<date>/ and a .tar.gz bundle.
# Run as root. Compare two bundles to spot what changed.

# Variables
BASE="/var/tmp"
SERVER=$(hostname)
DATE=$(date '+%d-%m-%y_%H%M%S')
DIRLOG="${BASE}/infoPrePost_${DATE}"
RES="${BASE}/${SERVER}_${DATE}.tar"
LOG="${DIRLOG}/${SERVER}.${DATE}.log"

echo " Output file: ${DIRLOG}/${SERVER}.${DATE}.log"
if [ ! -d ${DIRLOG} ];
then
        mkdir -p ${DIRLOG}
else
        clear
        echo "Folder Exists"
fi

# Creates a segment on the final output
segment () {
        title=$1

        echo "===================================================="  >> ${LOG} 2>&1
        echo ${title} >> ${LOG} 2>&1
        echo >> ${LOG} 2>&1
}

# Receives a functions and logs the result
logger () {
        func=$1
        ${func} >> ${LOG} 2>&1
}

noinfo () {

        echo "No info available in this section..." >> ${LOG} 2>&1
}

echo
echo "Running infoPrePost for server $(hostname)"
echo

        # Show version kernel release
        segment Kernel_Release
        echo -en "KERNEL_RELEASE:\t\t"
        /usr/bin/uname -a >> ${LOG} 2>&1
        /usr/bin/cat /etc/release >> ${LOG} 2>&1
        if [[ $(uname -r) == "5.11" ]]; then
        pkg info entire >> ${LOG} 2>&1
        fi
        echo -e "[DONE]"

        # Show boot disks information
        echo -en "BOOTDISKS:\t\t"
        segment BootDisks
        /usr/sbin/prtconf -vp | grep disk | grep -v "'disk'" >> ${LOG} 2>&1
        /usr/sbin/eeprom | egrep -e "boot-device|devalias" >> ${LOG} 2>&1
        echo "Boot Filesystem: $(df -h /|grep "/"|awk '{print $1}')" >> ${LOG} 2>&1
        echo -e "[DONE]"

        #show mounted filesystems
        segment Filesystems
        echo "Total Filesystem: $(/usr/sbin/df -h|wc -l)" >> ${LOG} 2>&1
        echo "________________________________________________________" >> ${LOG} 2>&1
        echo -en "FILE SYSTEMS:\t\t"
        /usr/sbin/df -h|sort >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show SVM info
        echo -en "SVM CONF:\t\t"
        if [ -x "/usr/sbin/metastat" ]; then
                segment SolarisVolumeManager
                /usr/sbin/metastat -ac >> ${DIRLOG}/metastat 2>&1
                /usr/sbin/metastat -ap >> ${LOG} 2>&1
            else
                noinfo
        fi
        echo -e "[DONE]"

        # Show ZFS info
        echo -en "ZFS CONF:\t\t"
        segment ZFS
        ZFSQDEPTH=`echo zfs_vdev_max_pending::print | /usr/bin/mdb  -k 2>/dev/null|awk -F"x" '{print $NF}'`
        echo "____________ Queue depth ZFS ___________________________" >> ${LOG} 2>&1
        echo $((0x$ZFSQDEPTH)) >> ${LOG} 2>&1
        echo "____________ Queue depth UFS ___________________________" >> ${LOG} 2>&1
        echo "sd_max_throttle/D"| mdb -k  2>/dev/null |tail -1 >> ${LOG} 2>&1
        echo "________________________________________________________" >> ${LOG} 2>&1
        /usr/sbin/zpool list >> ${LOG} 2>&1
        echo "$(/usr/sbin/zpool list | grep -v NAME | wc -l) Total Zpools" >> ${LOG} 2>&1
        /usr/sbin/zpool status >> ${LOG} 2>&1
        /usr/sbin/zfs list -t all >> ${LOG} 2>&1
        /usr/sbin/zfs get all >> ${DIRLOG}/zfs_properties
        echo -e "[DONE]"

        # Show SAN disks
        echo -en "SAN DISKS:\t\t"
        segment SANdisks
        echo "$(/usr/sbin/luxadm probe >> ${LOG} 2>&1 |grep rdsk|wc -l) Total SAN disks" >> ${LOG} 2>&1
        /usr/sbin/luxadm probe 2>&1 |grep rdsk >> ${LOG} 2>&1
        /usr/sbin/cfgadm -al >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show physical memory
        echo -en "PH MEMORY:\t\t"
        segment Memory
        /usr/sbin/prtconf -v |grep "Memory size" >> ${LOG} 2>&1
        /usr/sbin/prtconf -v >> ${DIRLOG}/prtconf_v.out 2>&1
        echo "____________ Swap _____________________________" >> ${LOG} 2>&1
        /usr/sbin/swap -l >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show physical processors
        echo -en "PROCESSOR:\t\t"
        segment Processor
        /usr/sbin/psrinfo -p -v >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show network information
        echo -en "NETWORK:\t\t"
        segment Network
        if [ $(uname -r) == "5.10" ]; then
                /usr/sbin/dladm show-dev 2>&1 | grep -v down |grep -v unknown >> ${LOG} 2>&1
                /usr/sbin/ifconfig -a >> ${LOG} 2>&1
        elif [[ $(uname -r) == "5.11" ]]; then
                /usr/sbin/dladm show-phys 2>&1 | egrep -v "down|unknown" >> ${LOG} 2>&1
                /usr/sbin/ipadm show-addr >> ${LOG} 2>&1

        fi
        echo "Configured Network Cards:" >> ${LOG} 2>&1
        /usr/bin/netstat -in >> ${LOG} 2>&1
        /usr/bin/netstat -rn >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show services
        segment Services
        SERV_FAULT=`svcs -x`
        if [ "$SERV_FAULT" != "" ]; then
                echo "____________ Service Fail ____________________________" >> ${LOG} 2>&1
                svcs -x >> ${LOG} 2>&1
                echo "______________________________________________________" >> ${LOG} 2>&1
        fi
        svcs  >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show HBA information
        echo -en "HBA PORTS:\t\t"
        segment HBA
        /usr/sbin/luxadm -e port >> ${LOG} 2>&1
        /usr/sbin/fcinfo hba-port |egrep "No Adapters Found|HBA Port WWN" |awk '{print $NF}' >> ${LOG} 2>&1 | while read output
        do
            if [ ${output} == "" ]; then
                echo "No Adapters Found" >> ${LOG} 2>&1
            fi
                hwp=$(/usr/sbin/fcinfo hba-port $output|grep "OS Device Name:"|awk '{print $4}')
                State=$(/usr/sbin/fcinfo hba-port $output|grep "State"|awk '{print $2}')
                Speed=$(/usr/sbin/fcinfo hba-port $output|grep "Current"|awk '{print $3}')
                ntape=$(/usr/sbin/fcinfo remote-port -sl -p $output | grep Ultrium |wc -l)
                ndisk=$(/usr/sbin/fcinfo remote-port -sl -p $output | grep rdsk |wc -l)

                    if [ $ndisk -gt 0 ]
                     then
                        echo $server"|"$hwp"|"$State"|"$Speed"|"$output"|Datos" >> ${LOG} 2>&1
                    fi

                    if [ $ntape -gt 0 ]
                     then
                        echo $server"|"$hwp"|"$State"|"$Speed"|"$output"|BCK" >> ${LOG} 2>&1
                     fi

                   if [ $ndisk -eq 0 ] && [ $ntape -eq 0 ]
                     then
                        echo $server"|"$hwp"|"$State"|"$Speed"|"$output"|Libre" >> ${LOG} 2>&1
                    fi
        done
        echo -e "[DONE]"

        # Show NTP information
        echo -en "NTP CONF:\t\t"
        segment NTP
        /usr/sbin/ntpq -p >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show Cluster info
        echo -en "CLUSTER:\t\t"
        segment SolarisCluster
        if [ -x "/usr/cluster/bin/clrg" ]; then
                /usr/cluster/bin/clrg status >> ${LOG} 2>&1
                /usr/cluster/bin/scstat >> ${LOG} 2>&1
                echo -e "[DONE]"
            else
                noinfo
                echo -e "[DONE]"
        fi

        # Show CRONTABS info
        echo -en "CRONTABS:\t\t"
        segment CRONTABS
        echo "$(/usr/bin/ps -fea|grep cron |grep -v grep|wc -l) Total Running crontabs" >> ${LOG} 2>&1
        /usr/bin/ps -fea|grep cron |grep -v grep >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Show zones info
        echo -en "ZONE CONF:\t\t"
        segment Zones
        /usr/sbin/zoneadm list -cv >> ${LOG} 2>&1
        /usr/sbin/zoneadm list -cv | grep -vi name | awk '{print $2}' | while read output; do echo "%%%%%% $output %%%%%%" >> ${LOG} 2>&1; /usr/sbin/zonecfg -z $output export >> ${LOG} 2>&1; done
        echo -e "[DONE]"

        # Show ORACLEVM info
        echo -en "ORACLEVM:\t\t"
        segment ORACLEVM
        if [ -x "/usr/sbin/ldm" ]; then
                /usr/sbin/ldm list >> ${LOG} 2>&1
                /usr/sbin/ldm list -l >> ${DIRLOG}/ldm_list_l 2>&1
                /usr/sbin/ldm list-bindings >> ${DIRLOG}/ldm_list_bindings 2>&1
                echo -e "[DONE]"
            else
                noinfo
                echo -e "[DONE]"
        fi

        # List current processes list.
        echo -en "PROCESSES:\t\t"
        /usr/bin/ps -fea >> ${DIRLOG}/ps_fea.out
        segment Process_JAVA
        echo -en "JAVA PROCESSES:\t\t"
        ps -ef |grep java |grep -v grep |sort -k 9|awk '{print $1 "       "$9,$10,$11,$12,$13,$14}'  >> ${LOG} 2>&1
        segment Process_DATABASE
        echo -en "DATABASE PROCESSES:\t\t"
        ps -ef|grep pmon|grep -v "grep pmon"|awk '{print $1 "    " $NF}'  >> ${LOG} 2>&1
        segment Listener
        ps -edf|grep tns |grep -v grep|awk '{print $10}' >> ${LOG} 2>&1
        echo -e "[DONE]"

        # List ASM disks
        echo -en "ASM DISKS:\t\t"
        segment ASM
                ls -ltrh /dev/asmdisk >> ${DIRLOG}/asmdisk_dir.out
        echo -e "[DONE]"


        # Backup conf files
        echo -en "CONF FILES:\t\t"
        /usr/bin/cp -rp /etc/passwd ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/resolv.conf ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/hosts ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/group ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/vfstab ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/system ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /var/spool/cron/crontabs ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/netmasks ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/defaultrouter ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/hostname.* ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/profile ${DIRLOG} >> ${LOG} 2>&1
        /usr/bin/cp -rp /etc/user_attr ${DIRLOG} >> ${LOG} 2>&1
        echo -e "[DONE]"

        # Compressing results
        echo -en "COMPRESS:\t\t"
        /usr/sbin/tar -cf ${RES} ${DIRLOG}
        /usr/bin/gzip ${RES}
        echo -e "[DONE]"

        # Sending email
        #/usr/bin/uuencode ${RES}.gz ${RES} | mailx -r "${MAIL_FROM}" -s "InfoPrePost for ${SERVER} - ${DATE}" "${MAIL_TO}"

        # Removing logs
        #echo -en "CLEANING UP:\t\t"
        #/usr/bin/rm -R ${DIRLOG}
        #echo -e "[DONE]"
        #echo
        #echo "Finished."

