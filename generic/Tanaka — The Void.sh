#!/bin/sh
# Tanaka — The Void

# source for these helper functions:
# https://github.com/chriskempson/base16-shell/blob/master/templates/default.mustache
if [ -n "$TMUX" ]; then
  # Tell tmux to pass the escape sequences through
  # (Source: http://permalink.gmane.org/gmane.comp.terminal-emulators.tmux.user/1324)
  put_template() { printf '\033Ptmux;\033\033]4;%d;rgb:%s\033\033\\\033\\' $@; }
  put_template_var() { printf '\033Ptmux;\033\033]%d;rgb:%s\033\033\\\033\\' $@; }
  put_template_custom() { printf '\033Ptmux;\033\033]%s%s\033\033\\\033\\' $@; }
elif [ "${TERM%%[-.]*}" = "screen" ]; then
  # GNU screen (screen, screen-256color, screen-256color-bce)
  put_template() { printf '\033P\033]4;%d;rgb:%s\007\033\\' $@; }
  put_template_var() { printf '\033P\033]%d;rgb:%s\007\033\\' $@; }
  put_template_custom() { printf '\033P\033]%s%s\007\033\\' $@; }
elif [ "${TERM%%-*}" = "linux" ]; then
  put_template() { [ $1 -lt 16 ] && printf "\e]P%x%s" $1 $(echo $2 | sed 's/\///g'); }
  put_template_var() { true; }
  put_template_custom() { true; }
else
  put_template() { printf '\033]4;%d;rgb:%s\033\\' $@; }
  put_template_var() { printf '\033]%d;rgb:%s\033\\' $@; }
  put_template_custom() { printf '\033]%s%s\033\\' $@; }
fi

# 16 color space
put_template 0  "31/0c/10"
put_template 1  "f6/6d/67"
put_template 2  "63/b3/76"
put_template 3  "d1/8e/35"
put_template 4  "6e/a1/e2"
put_template 5  "d8/7d/a2"
put_template 6  "5c/ad/b6"
put_template 7  "d6/c4/b4"
put_template 8  "5e/8a/a2"
put_template 9  "ff/a6/97"
put_template 10 "8c/d5/9b"
put_template 11 "ef/b6/56"
put_template 12 "94/c6/f9"
put_template 13 "f3/a6/ca"
put_template 14 "89/cf/d3"
put_template 15 "f9/f0/e8"

color_foreground="ed/de/d0"
color_background="0f/32/43"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "edded0"
  put_template_custom Ph "0f3243"
  put_template_custom Pi "f9f0e8"
  put_template_custom Pj "652a2e"
  put_template_custom Pk "edded0"
  put_template_custom Pl "e24942"
  put_template_custom Pm "0f3243"
else
  put_template_var 10 $color_foreground
  put_template_var 11 $color_background
  if [ "${TERM%%-*}" = "rxvt" ]; then
    put_template_var 708 $color_background # internal border (rxvt)
  fi
  put_template_custom 12 ";7" # cursor (reverse video)
fi

# clean up
unset -f put_template
unset -f put_template_var
unset -f put_template_custom

unset color_foreground
unset color_background
