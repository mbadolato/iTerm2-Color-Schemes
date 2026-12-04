#!/bin/sh
# Santa Syntax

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
put_template 0  "d6/da/da"
put_template 1  "f8/cf/d3"
put_template 2  "c8/e1/bb"
put_template 3  "f2/d7/96"
put_template 4  "c5/dc/f2"
put_template 5  "eb/d1/ef"
put_template 6  "b7/e2/da"
put_template 7  "d7/da/d3"
put_template 8  "e0/e3/e3"
put_template 9  "fa/db/de"
put_template 10 "d5/e8/cb"
put_template 11 "f5/e1/af"
put_template 12 "d3/e4/f5"
put_template 13 "f0/dc/f3"
put_template 14 "c8/e9/e3"
put_template 15 "e1/e3/de"

color_foreground="df/dd/d4"
color_background="b5/1f/2a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dfddd4"
  put_template_custom Ph "b51f2a"
  put_template_custom Pi "e1e3de"
  put_template_custom Pj "bd454c"
  put_template_custom Pk "dfddd4"
  put_template_custom Pl "f2d796"
  put_template_custom Pm "b51f2a"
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
