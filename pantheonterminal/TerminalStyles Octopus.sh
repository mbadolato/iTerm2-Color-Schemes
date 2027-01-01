#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='TerminalStyles Octopus'
cursor-color='#f8a060'
foreground='#ffe0cc'
background='rgba(3,12,24,.95)'
palette='#06223e:#e8503a:#5aa84e:#f8a060:#2a90c0:#c84aa0:#8ad0e4:#ffe0cc:#4a7894:#ff7a5a:#8ad07a:#ffc890:#6ab8e0:#e05a7a:#e0f8ff:#fff4dc'
COLORS
