#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='GitHub Dark Colorblind'
cursor-color='#58a6ff'
foreground='#f0f6fc'
background='rgba(13,17,23,.95)'
palette='#2f3742:#f0883e:#58a6ff:#d29922:#58a6ff:#be8fff:#39c5cf:#f0f6fc:#656c76:#ffa657:#79c0ff:#e3b341:#79c0ff:#d2a8ff:#56d4dd:#ffffff'
COLORS
