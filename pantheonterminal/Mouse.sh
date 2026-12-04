#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Mouse'
cursor-color='#b8c997'
foreground='#dedcd3'
background='rgba(52,48,37,.95)'
palette='#939c9d:#dea093:#b8c997:#e2c17f:#9fbed6:#c8a7d0:#94cec1:#c5c9c0:#adb4b5:#e6b7ad:#c9d6b0:#e9d09e:#b6cee0:#d5bcdb:#aedad0:#d3d6cf'
COLORS
