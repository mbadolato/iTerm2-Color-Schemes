#!/bin/sh
# Evening Iris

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
put_template 0  "b7/bd/bd"
put_template 1  "e4/ae/b5"
put_template 2  "bc/d1/ad"
put_template 3  "e6/cf/9c"
put_template 4  "b0/ca/ea"
put_template 5  "d2/b8/e8"
put_template 6  "a6/d8/d0"
put_template 7  "c5/c9/c0"
put_template 8  "c8/cd/cd"
put_template 9  "ea/c1/c7"
put_template 10 "cc/dc/c1"
put_template 11 "ec/db/b4"
put_template 12 "c3/d7/ef"
put_template 13 "dd/c9/ee"
put_template 14 "bb/e1/db"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="25/2c/4b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "252c4b"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "4a4f66"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "e6cf9c"
  put_template_custom Pm "252c4b"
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
