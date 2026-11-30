#!/bin/bash

city=Casablanca

obs_temp=$(curl -s wttr.in/$city?T |grep -m 1 '°.' | grep -Eo -e '-?[[:digit:]].*')
echo "This is line for $obs_temp"
echo "The current Temprature of $city:$obs_temp"


