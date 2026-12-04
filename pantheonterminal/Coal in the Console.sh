#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Coal in the Console'
cursor-color='#eac17f'
foreground='#dedcd3'
background='rgba(24,25,27,.95)'
palette='#9fa7a8:#e89194:#a8cea6:#eac17f:#9bbee1:#d6add3:#9cd4cb:#c5c9c0:#b6bcbd:#eeabae:#bddabb:#efd09e:#b3cee8:#e0c1de:#b4ded7:#d3d6cf'
COLORS
