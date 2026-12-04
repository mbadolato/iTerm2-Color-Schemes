#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Neo'
cursor-color='#76e596'
foreground='#dedcd3'
background='rgba(10,16,14,.95)'
palette='#929b9c:#ed9290:#76e596:#d9d88a:#8dbfd5:#bea5cf:#77d6bf:#c5c9c0:#acb3b4:#f1acab:#97ebaf:#e2e1a6:#a8cedf:#cebbdb:#98e0ce:#d3d6cf'
COLORS
