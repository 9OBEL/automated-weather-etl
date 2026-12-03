#!/bin/bash

city=Casablanca

obs_temp=$(curl -s wttr.in/$city?T |grep -m 1 '°.' | grep -Eo -e '-?[[:digit:]].*')
echo "This is line for $obs_temp"
echo "The current Temprature of $city:$obs_temp"

#to extract the forecast temp for noon tommorow

fc_temp=$(curl -s wttr.in/$city?T | head -23 | tail -1 | grep '°.' | cut -d 'C' -f2 | grep -Eo -e '-?[[:digit:]].*')
echo "The forecastd temprature for noon tommorrow for $city :$fc_temp C"

#assign the coutnry and city to variable Tz 
TZ='Morocco/Casablanca'

#using the command subsition to store the current  day etc

day=$(TZ='Morocco/Casablanca' date -u +%d)
month=$(TZ='Morroco/Casablanca' date +%m)
year=$(TZ='Moroco/Casablanca' date +%Y)

record=$(echo -e "$year\t$month\t$day\tobs_temp\t$fc_temp C")
echo "$record">>rx_pro.log
