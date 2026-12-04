#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Trinity'
cursor-color='#9cd5be'
foreground='#dedcd3'
background='rgba(11,17,22,.95)'
palette='#98a1a2:#e899a6:#9cd5be:#d0dba2:#9abee4:#b8add8:#85ddd1:#c5c9c0:#b1b8b8:#eeb1bb:#b4dfce:#dbe4b8:#b2ceea:#c9c1e1:#a2e5dc:#d3d6cf'
COLORS
