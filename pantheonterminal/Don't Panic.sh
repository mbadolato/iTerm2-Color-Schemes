#!/bin/bash
dconf load /org/pantheon/terminal/settings/ <<COLORS
[/]
name='Don't Panic'
cursor-color='#72ccc0'
foreground='#d2e7c7'
background='rgba(13,25,48,.95)'
palette='#23314b:#f18d87:#add867:#eacb64:#83adf0:#df95ce:#72ccc0:#becfc6:#8293ab:#ffb1a1:#cdf68c:#ffe598:#b0ccff:#f6b8e5:#a0eadb:#f1f5db'
COLORS
