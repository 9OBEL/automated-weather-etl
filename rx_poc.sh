#!/bin/bash

city=Casablanca

curl -s wttr.in/$city?T --output weather_report
