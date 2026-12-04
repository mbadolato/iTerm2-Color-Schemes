#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Inkstone'
cursor-color='#d7bd8d'
foreground='#dedcd3'
background='rgba(18,22,29,.95)'
palette='#9da5a6:#da9c98:#a8c49d:#d7bd8d:#9bb7da:#c2a7d5:#91c4c0:#c5c9c0:#b5bbbb:#e3b4b1:#bdd2b5:#e1cda8:#b3c8e3:#d1bcdf:#abd2cf:#d3d6cf'
COLORS
