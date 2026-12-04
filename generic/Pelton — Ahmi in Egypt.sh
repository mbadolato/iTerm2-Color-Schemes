#!/bin/sh
# Pelton — Ahmi in Egypt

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
put_template 0  "1d/1f/48"
put_template 1  "f4/4f/5d"
put_template 2  "37/b0/85"
put_template 3  "e9/a1/29"
put_template 4  "57/8e/f8"
put_template 5  "c3/72/db"
put_template 6  "2b/b3/b7"
put_template 7  "e2/d6/c2"
put_template 8  "43/47/84"
put_template 9  "fa/8d/87"
put_template 10 "6b/d2/a8"
put_template 11 "fc/cc/72"
put_template 12 "8b/b5/fa"
put_template 13 "dd/92/f4"
put_template 14 "74/d3/d8"
put_template 15 "f6/f1/e7"

color_foreground="ee/c8/65"
color_background="12/16/3b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "eec865"
  put_template_custom Ph "12163b"
  put_template_custom Pi "f9dd91"
  put_template_custom Pj "303166"
  put_template_custom Pk "eec865"
  put_template_custom Pl "eec865"
  put_template_custom Pm "12163b"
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
