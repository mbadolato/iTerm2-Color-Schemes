#!/bin/sh
# Condo — Nude 33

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
put_template 0  "18/35/4d"
put_template 1  "eb/83/73"
put_template 2  "87/b6/51"
put_template 3  "c1/a0/57"
put_template 4  "55/ae/e8"
put_template 5  "d6/88/b4"
put_template 6  "5a/b3/c8"
put_template 7  "da/cc/d6"
put_template 8  "77/61/74"
put_template 9  "ff/b1/9d"
put_template 10 "ae/d7/83"
put_template 11 "e1/c4/87"
put_template 12 "81/d3/fd"
put_template 13 "ed/b2/df"
put_template 14 "8c/d5/e6"
put_template 15 "f4/ec/f2"

color_foreground="cf/e5/f3"
color_background="01/1a/2d"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "cfe5f3"
  put_template_custom Ph "011a2d"
  put_template_custom Pi "ebf7ff"
  put_template_custom Pj "163c54"
  put_template_custom Pk "cfe5f3"
  put_template_custom Pl "eba295"
  put_template_custom Pm "011a2d"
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
