#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Blue Pill'
cursor-color='#afd1b0'
foreground='#dedcd3'
background='rgba(6,43,105,.95)'
palette='#afb6b7:#f1a1ab:#afd1b0:#e4d18c:#8dc5f6:#cab1e6:#98d7d9:#c5c9c0:#c2c8c8:#f4b8bf:#c2dcc3:#eadca8:#a8d3f8:#d7c4ec:#b1e1e2:#d3d6cf'
COLORS
