#!/bin/sh
# Gotham Noir - Year One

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
put_template 0  "15/17/1a"
put_template 1  "e8/6a/74"
put_template 2  "63/c7/94"
put_template 3  "f0/c9/46"
put_template 4  "74/ae/eb"
put_template 5  "b6/95/e8"
put_template 6  "68/c5/ce"
put_template 7  "d8/d6/cf"
put_template 8  "87/8d/96"
put_template 9  "f2/8b/94"
put_template 10 "7e/d8/a9"
put_template 11 "f7/d9/6d"
put_template 12 "93/c2/f2"
put_template 13 "c8/ae/f0"
put_template 14 "84/d6/de"
put_template 15 "ec/ea/e4"

color_foreground="d8/d6/cf"
color_background="15/17/1a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d8d6cf"
  put_template_custom Ph "15171a"
  put_template_custom Pi "eceae4"
  put_template_custom Pj "323a46"
  put_template_custom Pk "eceae4"
  put_template_custom Pl "f0c946"
  put_template_custom Pm "111316"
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
