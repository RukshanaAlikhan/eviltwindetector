#!/bin/bash

echo "Checking any duplicate SSIDs....."
echo 

echo "Scanning for nearby networks...."
echo 

scanning for networks around you
nmcli -f SSID,BSSID device wifi list > wifiScan.txt

echo "Scan is saved to wifiScan.txt"
echo 

#the main detection point , we will use fake file, and if theres similar ones , the output will be put to another file
cut -d'|' -f1 wifiScan.txt | sort | uniq -d > suspiciousSSIDs.txt

if [ -s suspiciousSSIDs.txt ]; then #if the file is greater than zero , this is just to check if the file exists and is not empty
        echo "Possible suspicious duplicate SSIDs are found"
        echo 

        while read -r ssid  #read one line and store it inside the variable called ssid 
        do
          echo "SSID : $ssid"
          echo "Match access points : "
          # match at the start of the line
          awk -F '|' -v target="$ssid" '$1 == target {print}' wifiScan.txt  
          echo 
        done < suspiciousSSIDs.txt  #reads input for the loop from this file 
else
        echo "No suspicious duplicate SSIDs found"
fi 
