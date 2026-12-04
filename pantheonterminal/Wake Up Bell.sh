#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Wake Up Bell'
cursor-color='#835f1c'
foreground='#232b24'
background='rgba(245,230,189,.95)'
palette='#302a20:#9b4b3f:#436440:#835f1c:#396a89:#7f5a78:#346d69:#665646:#231f17:#71372e:#31492f:#604514:#2a4d64:#5d4258:#26504d:#4a3f33'
COLORS
