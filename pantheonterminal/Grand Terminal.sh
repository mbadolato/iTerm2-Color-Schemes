#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Grand Terminal'
cursor-color='#dcb67a'
foreground='#e9dfcf'
background='rgba(41,29,45,.95)'
palette='#3d2c40:#d58d91:#a6ba90:#dcb67a:#9eafcb:#c89dba:#8dbdb6:#cdbfaf:#a28e9f:#ecb0ac:#c6d5aa:#f1d19e:#bfcde5:#e2bdd3:#b0dbce:#fff0d9'
COLORS
