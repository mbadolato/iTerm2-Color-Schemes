#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='GitHub Dark Default'
cursor-color='#2f81f7'
foreground='#f0f6fc'
background='rgba(13,17,23,.95)'
palette='#2f3742:#ff7b72:#3fb950:#d29922:#58a6ff:#be8fff:#39c5cf:#f0f6fc:#656c76:#ffa198:#56d364:#e3b341:#79c0ff:#d2a8ff:#56d4dd:#ffffff'
COLORS
