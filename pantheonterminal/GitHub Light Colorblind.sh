#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='GitHub Light Colorblind'
cursor-color='#0969da'
foreground='#1f2328'
background='rgba(255,255,255,.95)'
palette='#1f2328:#bc4c00:#0550ae:#4d2d00:#0969da:#8250df:#1b7c83:#59636e:#393f46:#953800:#0969da:#633c01:#218bff:#a475f9:#3192aa:#818b98'
COLORS
