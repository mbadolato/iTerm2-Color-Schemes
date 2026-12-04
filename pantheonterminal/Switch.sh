#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Switch'
cursor-color='#36553e'
foreground='#34383a'
background='rgba(239,241,222,.95)'
palette='#414444:#823541:#36553e:#654a24:#33516a:#634462:#225657:#524e4b:#313434:#632831:#29412f:#4d381b:#273e51:#4b344a:#1a4142:#3e3b39'
COLORS
