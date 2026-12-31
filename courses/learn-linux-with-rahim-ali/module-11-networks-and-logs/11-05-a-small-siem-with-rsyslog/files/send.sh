#!/bin/bash
# lab: three made-up machines send their log lines to the collector (addresses from RFC 5737, reserved for examples)
s() { printf '<38>1 %s %s %s %s - - %s\n' "$(date -u +%FT%T.%3NZ)" "$1" "$2" "$3" "$4" > /dev/tcp/127.0.0.1/10514; sleep 1; }
s web01  sshd 2201 "Accepted password for deploy from 198.51.100.7 port 50112 ssh2"
s db01   CRON 3302 "(root) CMD (/usr/local/bin/backup.sh)"
s web01  sshd 2207 "Failed password for root from 203.0.113.50 port 51122 ssh2"
s db01   sshd 3310 "Failed password for admin from 203.0.113.50 port 51140 ssh2"
s mail01 sshd 4401 "Failed password for oracle from 203.0.113.50 port 51166 ssh2"
s mail01 sshd 4402 "Accepted password for oracle from 203.0.113.50 port 51170 ssh2"
