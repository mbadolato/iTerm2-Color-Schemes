#!/bin/sh
# Pelton — Messengers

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
put_template 0  "20/3b/4d"
put_template 1  "d4/88/71"
put_template 2  "74/b3/a2"
put_template 3  "ce/b7/5e"
put_template 4  "68/99/e2"
put_template 5  "9f/94/d2"
put_template 6  "7b/b4/ce"
put_template 7  "c5/d8/de"
put_template 8  "6c/84/92"
put_template 9  "ee/ac/94"
put_template 10 "9d/d1/c0"
put_template 11 "ea/e1/9b"
put_template 12 "95/bd/f4"
put_template 13 "c0/b5/ea"
put_template 14 "a5/d3/e6"
put_template 15 "f6/f5/ee"

color_foreground="ca/db/e2"
color_background="0b/27/37"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "cadbe2"
  put_template_custom Ph "0b2737"
  put_template_custom Pi "f1eabc"
  put_template_custom Pj "24475c"
  put_template_custom Pk "cadbe2"
  put_template_custom Pl "dfcb74"
  put_template_custom Pm "0b2737"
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
