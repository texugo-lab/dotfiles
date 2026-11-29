#!env /usr/bin/bash
notify-send.exe --title \
	"Now Playing - $(mpc -f %title% current)" \
	"$(mpc -f %artist% current)" > /dev/null
