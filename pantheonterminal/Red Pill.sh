#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Red Pill'
cursor-color='#bfd6a4'
foreground='#dedcd3'
background='rgba(133,31,43,.95)'
palette='#b1b8b8:#f4b0a3:#bfd6a4:#f2d08e:#afd0e8:#ddbade:#a3ddd1:#c5c9c0:#c4c9c9:#f7c3b9:#cee0ba:#f5dba9:#c2dbee:#e5cbe6:#b9e5dc:#d3d6cf'
COLORS
