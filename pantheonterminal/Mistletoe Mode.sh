#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Mistletoe Mode'
cursor-color='#6e4c20'
foreground='#34383a'
background='rgba(221,231,209,.95)'
palette='#414444:#7a3237:#3e623c:#6e4c20:#2f5178:#6a466d:#26656b:#54504c:#313434:#5d262a:#2f4a2e:#543a18:#243e5b:#513553:#1d4d51:#403d3a'
COLORS
