#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='TerminalStyles Phosphor'
cursor-color='#ffb000'
foreground='#33ff5e'
background='rgba(2,13,2,.95)'
palette='#020d02:#b37400:#1faa3f:#c28f00:#2f9e5f:#3aa86f:#24b06a:#8fdc9b:#2f6b3a:#ffb000:#33ff5e:#ffc733:#5fd98f:#72e0a2:#4ce6a0:#d6ffe0'
COLORS
