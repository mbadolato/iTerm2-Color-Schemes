#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Daylight'
cursor-color='#141414'
foreground='#141414'
background='rgba(245,235,227,.95)'
palette='#afa59e:#616161:#9935a2:#4060a3:#7e5c05:#546903:#c5031f:#2b2119:#b5aba3:#034d4d:#790d83:#254283:#5a4100:#3b4b01:#8f0113:#616161'
COLORS
