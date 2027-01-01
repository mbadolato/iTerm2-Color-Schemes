#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='TerminalStyles Sober'
cursor-color='#d5d5d5'
foreground='#d5d5d5'
background='rgba(10,10,10,.95)'
palette='#0a0a0a:#a85050:#6e8e6e:#a89878:#7a9999:#8a7a8a:#8a9b9b:#d5d5d5:#4a4a4a:#c87878:#8eae8e:#c8b898:#9ab8b8:#aa9aaa:#a8b9b9:#f0f0f0'
COLORS
