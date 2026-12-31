#!/bin/sh
# Cornflower Cloud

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
put_template 0  "41/44/44"
put_template 1  "74/2f/3e"
put_template 2  "31/4c/33"
put_template 3  "5d/40/1a"
put_template 4  "2c/46/6e"
put_template 5  "5e/38/65"
put_template 6  "1c/4c/54"
put_template 7  "49/45/42"
put_template 8  "31/34/34"
put_template 9  "58/24/2f"
put_template 10 "25/3a/27"
put_template 11 "47/31/14"
put_template 12 "21/35/54"
put_template 13 "47/2b/4d"
put_template 14 "15/3a/40"
put_template 15 "37/34/32"

color_foreground="34/38/3a"
color_background="d7/e1/f3"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "34383a"
  put_template_custom Ph "d7e1f3"
  put_template_custom Pi "373432"
  put_template_custom Pj "2c466e"
  put_template_custom Pk "ffffff"
  put_template_custom Pl "5d401a"
  put_template_custom Pm "d7e1f3"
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
