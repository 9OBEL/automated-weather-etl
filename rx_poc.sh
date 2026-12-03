#!/bin/bash

city=Casablanca

obs_temp=$(curl -s wttr.in/$city?T |grep -m 1 '°.' | grep -Eo -e '-?[[:digit:]].*')
echo "This is line for $obs_temp"
echo "The current Temprature of $city:$obs_temp"

#to extract the forecast temp for noon tommorow

fc_temp=$(curl -s wttr.in/$city?T | head -23 | tail -1 | grep '°.' | cut -d 'C' -f2 | grep -Eo -e '-?[[:digit:]].*')
echo "The forecastd temprature for noon tommorrow for $city :$fc_temp C"

