#!/bin/sh -e

export ENV=$HOME/.kshrc

setxkbmap -layout 'us,lt' -option \
	'grp:alt_space_toggle,grp_led:caps,ctrl:nocaps'

unclutter -root -idle 2 -noevents &

xidle &

xsetroot -solid black
exec cwm
