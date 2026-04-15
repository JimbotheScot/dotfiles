#!/bin/bash
LOCATION="Evanton"

while true; do
  RAW=$(curl -sf --retry 5 --retry-delay 10 "https://wttr.in/${LOCATION}?format=3")
  TEMP=$(echo "$RAW" | grep -oP "[+-]?[0-9]+°C")
  CONDITION=$(curl -sf --retry 5 --retry-delay 10 "https://wttr.in/${LOCATION}?format=%C")

  case "$CONDITION" in
    *Sunny*)    ICON="󰖙" ;;
    *Clear*)    ICON="󰖔" ;;
    *Cloudy*)   ICON="󰖐" ;;
    *Overcast*) ICON="󰖐" ;;
    *Rain*)     ICON="󰖗" ;;
    *Drizzle*)  ICON="󰖔" ;;
    *Snow*)     ICON="󰼶" ;;
    *Sleet*)    ICON="󰖘" ;;
    *Thunder*)  ICON="󰖓" ;;
    *Fog*)      ICON="󰖑" ;;
    *Mist*)     ICON="󰖑" ;;
    *)          ICON="󰖙" ;;
  esac

  if [ -n "$TEMP" ]; then
    printf "{\"text\": \"%s %s: %s %s\", \"alt\": \"\"}\n" "$ICON" "$LOCATION" "$CONDITION" "$TEMP"
  else
    printf "{\"text\": \"weather: N/A\", \"alt\": \"\"}\n"
  fi
  sleep 600
done
