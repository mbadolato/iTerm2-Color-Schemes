#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='GitHub Dark Dimmed'
cursor-color='#539bf5'
foreground='#d1d7e0'
background='rgba(33,40,48,.95)'
palette='#2f3742:#f47067:#57ab5a:#c69026:#539bf5:#b083f0:#39c5cf:#f0f6fc:#656c76:#ff938a:#6bc46d:#daaa3f:#6cb6ff:#dcbdfb:#56d4dd:#cdd9e5'
COLORS
