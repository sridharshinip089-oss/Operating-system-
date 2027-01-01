#!/bin/bash 
LOCKFILE="/tmp/mylock" 
while [ -f "$LOCKFILE" ] 
do 
sleep 1 
done 
touch "$LOCKFILE" 
echo "Entering Critical Section" 
sleep 5 
echo "Leaving Critical Section" 
rm -f "$LOCKFILE" 
SAMPLE OUTPUT 
C PROGRAM 
Parent Process Entering Critical Section 
Parent Process Leaving Critical Section 
Child Process Entering Critical Section 
Child Process Leaving Critical Section 
OR 
Child Process Entering Critical Section 
Child Process Leaving Critical Section 
Parent Process Entering Critical Section 
Parent Process Leaving Critical Section 
(Only one process enters the critical section at a time.)
