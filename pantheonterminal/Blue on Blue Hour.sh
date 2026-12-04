#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Blue on Blue Hour'
cursor-color='#62431c'
foreground='#34383a'
background='rgba(220,232,244,.95)'
palette='#414444:#7b3237:#335131:#62431c:#2c4b70:#5e3e62:#1e5055:#4d4946:#313434:#5d262a:#273e25:#4a3315:#213955:#472f4a:#173d41:#3b3735'
COLORS
