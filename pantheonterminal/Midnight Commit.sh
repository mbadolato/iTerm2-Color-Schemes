#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Midnight Commit'
cursor-color='#efd28a'
foreground='#dedcd3'
background='rgba(20,19,34,.95)'
palette='#9ba4a5:#f1a0ae:#b9d19c:#efd28a:#a4bff0:#d8aced:#9ddcd7:#c5c9c0:#b3babb:#f4b7c1:#cadcb4:#f3dda6:#bacef4:#e1c0f1:#b5e4e1:#d3d6cf'
COLORS
