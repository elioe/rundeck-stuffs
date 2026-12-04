#!/bin/bash
#########################################################################
# harden-solaris.sh — baseline hardening for Solaris 8/9/10 (2008-era).
#
# Applies a security baseline and writes two audit reports:
#   - locks system accounts with no password (NP -> *LK*)
#   - /etc/profile: PATH, prompt, TIMEOUT, umask, last-login message
#   - /etc/issue: legal warning banner
#   - /etc/default/passwd: password complexity and aging
#   - password aging (passwd -n/-w/-x) for accounts matching ADMIN_USER_REGEX
#   - /etc/inet/inetd.conf: comments out legacy services (r-services, talk,
#     finger, echo, chargen, ...)
#   - /etc/default/su and /etc/default/login: logging, retries, umask, PATH
#   - ftpusers: denies FTP to root
#   - permissions on sensitive files
#   - root crontab: sar statistics every 5 minutes, purge after 4 days
#   - /tmp/CHECKING.<date>.<host>: duplicate UIDs, home dirs, .rhosts/.netrc/
#     hosts.equiv, world-writable files
#   - /tmp/CHECKING2.<date>.<host>: setuid/setgid files outside system dirs
#
# Every file is backed up as <file>.old.<mmddyy> before it is changed.
# Run as root, on a test system first.
#########################################################################

# Accounts that get password aging (personal admin accounts).
ADMIN_USER_REGEX="${ADMIN_USER_REGEX:-^[ec][0-9]}"
ORG_NAME="${ORG_NAME:-EXAMPLE CORP}"

fecha=$(date '+%m%d%y')

if [ -f /etc/ftpd/ftpusers ]; then FTPUSERS=/etc/ftpd/ftpusers; else FTPUSERS=/etc/ftpusers; fi

backup() { cp -p "$1" "$1.old.${fecha}"; }

# Lock OS administrative accounts that have no password
function fixShadow {
  backup /etc/shadow
  sed 's/:NP:/:*LK*:/g' /etc/shadow > /var/tmp/shadow.${fecha}
  mv /var/tmp/shadow.${fecha} /etc/shadow
  pwconv
}

# Session variables in /etc/profile
function fixProfile {
  tmpfile="/var/tmp/profile.${fecha}"
  backup /etc/profile
  : > $tmpfile
  while read line; do
    if echo "$line" | grep '^export LOGNAME PATH' > /dev/null; then
       echo "" >> $tmpfile
       echo "PATH=/usr/local/bin:\$PATH:/usr/sbin" >> $tmpfile
       echo "PS1=\"[\`/usr/ucb/whoami\`@\`uname -n\`]> \"" >> $tmpfile
       echo "TIMEOUT=300" >> $tmpfile
       echo "umask 027" >> $tmpfile
       echo "export LOGNAME PATH PS1 TIMEOUT" >> $tmpfile
       echo 'echo "Last login: `/usr/bin/last -n 1`"' >> $tmpfile
       echo "" >> $tmpfile
    else
       echo "$line" >> $tmpfile
    fi
  done < /etc/profile
  mv $tmpfile /etc/profile
}

# Legal warning banner
function fixBanner {
  cat > /etc/issue <<EOT


                                  ${ORG_NAME}

          NOTICE: you have accessed a system owned by ${ORG_NAME}.
          You must be authorized before using it, and you are strictly
          limited to the use set out in that authorization. Unauthorized
          access to this system, or misuse of it, is prohibited and is
          against the corporate security policy and applicable law.
          Disclosing internal information of the company or its
          customers without authorization may be a breach of company
          policy and may even constitute an offence.

                                  Host $(uname -n)


EOT
}

# Password complexity and aging defaults
function fixPASSWD {
  backup /etc/default/passwd
  cat > /etc/default/passwd <<EOT
MAXWEEKS=10
MINWEEKS=3
WARNWEEKS=2
PASSLENGTH=10
MINDIFF=7
MINALPHA=4
MINUPPER=2
MINLOWER=2
MAXREPEATS=1
MINDIGIT=1
WHITESPACE=YES
HISTORY=10
#DICTIONLIST=/usr/share/lib/dict/words
#DICTIONDBDIR=/var/passwd
EOT
}

# Password aging for personal admin accounts
function fixAging {
  backup /etc/passwd
  for i in $(awk -F':' '{print $1}' /etc/passwd | grep "$ADMIN_USER_REGEX"); do
    passwd -n 21 -w 14 -x 70 $i
  done
}

# Disable legacy services in inetd.conf
function fixINET {
  backup /etc/inet/inetd.conf
  sed -e 's/^exec[ 	]/#&/'    -e 's/^shell[ 	]/#&/'   -e 's/^login[ 	]/#&/' \
      -e 's/^daytime[ 	]/#&/' -e 's/^talk[ 	]/#&/'    -e 's/^uucp[ 	]/#&/' \
      -e 's/^finger[ 	]/#&/'  -e 's/^echo[ 	]/#&/'    -e 's/^discard[ 	]/#&/' \
      -e 's/^chargen[ 	]/#&/' -e 's/^printer[ 	]/#&/' -e 's/^sprayd/#&/' \
      -e 's/^100153/#&/' \
      /etc/inet/inetd.conf > /var/tmp/inet.${fecha}
  mv /var/tmp/inet.${fecha} /etc/inet/inetd.conf
}

# su logging
function fixSU {
  backup /etc/default/su
  sed -e 's/^#SULOG/SULOG/' -e 's/^#CONSOLE/CONSOLE/' -e 's/^#SYSLOG/SYSLOG/' \
      /etc/default/su > /var/tmp/su.${fecha}
  mv /var/tmp/su.${fecha} /etc/default/su
}

# Login retries, umask, timeout, root console only, PATH
function fixLOGIN {
  backup /etc/default/login
  sed -e 's/^#*RETRIES=[0-9]*/RETRIES=3/' -e 's/^#*UMASK=022/UMASK=027/' \
      -e 's/^#TIMEOUT=300/TIMEOUT=300/' -e 's/^# *CONSOLE/CONSOLE/' \
      -e 's/^PATH/#PATH/' -e 's/^SUPATH/#SUPATH/' \
      /etc/default/login > /var/tmp/login.${fecha}
  echo "PATH=/bin:/usr/bin" >> /var/tmp/login.${fecha}
  echo "SUPATH=/bin:/usr/sbin:/usr/bin" >> /var/tmp/login.${fecha}
  mv /var/tmp/login.${fecha} /etc/default/login
}

# Deny FTP to root
function fixFTP {
  backup $FTPUSERS
  sed 's/^#root/root/' $FTPUSERS > /var/tmp/ftp.${fecha}
  mv /var/tmp/ftp.${fecha} $FTPUSERS
}

# Permissions on administrative files
function fixFILES {
  chmod 644 /etc/passwd /etc/group /etc/hosts /etc/profile $FTPUSERS
  chmod 600 /etc/inet/inetd.conf /etc/syslog.conf /var/adm/sulog /.profile
  chmod 400 /etc/shadow
  chmod 666 /dev/null
  chmod 700 /etc/security
}

# sar statistics in root's crontab
function fixCRONTAB {
  crontabfile="/var/spool/cron/crontabs/root"
  backup $crontabfile
  echo "# sar statistics every 5 minutes" >> $crontabfile
  echo "0,5,10,15,20,25,30,35,40,45,50,55 * * * * /usr/lib/sa/sa1" >> $crontabfile
  echo "# purge sar files so the disk does not fill up" >> $crontabfile
  echo '16 3 * * * /usr/bin/find /var/adm/sa -name "sa*" -mtime +4 -exec rm {} \;' >> $crontabfile
}

# Audit report: UIDs, home dirs, trust files, world-writable files
function checkout {
  tmpfile="/tmp/CHECKING.${fecha}.$(uname -n)"
  {
    echo "******************* Users with shared UIDs *******************"
    awk -F':' '{print $3}' /etc/passwd | sort -n | uniq -d | while read a; do
      awk -F':' -v u="$a" '$3 == u' /etc/passwd
    done
    echo
    echo "******************* Home directories of admin users **********"
    awk -F':' -v r="$ADMIN_USER_REGEX" '$1 ~ r {print $6}' /etc/passwd | sort | while read a; do
      ls -ld "$a" 2>&1 | sed "s/^/$(hostname) /"
    done
    echo
    echo "******************* .rhosts, .netrc and hosts.equiv ***********"
    find / \( -name .rhosts -o -name .netrc -o -name hosts.equiv \) -exec ls -l {} \; 2>/dev/null
    echo
    echo "******************* World-writable files (o+w) ****************"
    find / -perm -o+w 2>/dev/null
  } > $tmpfile
}

# Audit report: setuid / setgid files outside system directories
function checkout2 {
  tmpfile="/tmp/CHECKING2.${fecha}.$(uname -n)"
  skip='^/usr/sbin|^/usr/bin|^/dev|^/bin|^/sbin'
  {
    echo "**** g+s files ****";      find / -perm -g+s 2>/dev/null | egrep -v "$skip"; echo
    echo "**** u+s files ****";      find / -perm -u+s 2>/dev/null | egrep -v "$skip"; echo
    echo "**** u+s,g+s files ****";  find / -perm -u+s,-g+s 2>/dev/null | egrep -v "$skip"
  } > $tmpfile
}

############################## MAIN ###########################

step() { echo -n "$1... "; shift; "$@"; echo " OK"; }

step "Locking accounts with no password"      fixShadow
step "Setting session variables"              fixProfile
step "Writing login banner"                   fixBanner
step "Setting password policy"                fixPASSWD
step "Setting password aging"                 fixAging
step "Disabling inetd legacy services"        fixINET
step "Setting su options"                     fixSU
step "Setting login options"                  fixLOGIN
step "Setting FTP users"                      fixFTP
step "Fixing file permissions"                fixFILES
step "Adding sar statistics to crontab"       fixCRONTAB
step "Auditing users and files"               checkout
step "Auditing setuid/setgid files"           checkout2
echo "Review /etc/shadow, /etc/inet/inetd.conf and the /tmp/CHECKING* reports."
