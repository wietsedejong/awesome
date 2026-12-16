#!/bin/bash
if pgrep -u "$USER" -x "picom" > /dev/null
then
	pkill -u "$USER" -x picom
else
	picom -b --config ~/.config/awesome/picom.conf
fi
