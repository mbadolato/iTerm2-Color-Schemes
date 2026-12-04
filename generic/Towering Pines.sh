#!/bin/sh
# Towering Pines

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
put_template 0  "11/2b/23"
put_template 1  "e5/b1/a1"
put_template 2  "c1/d5/9b"
put_template 3  "e8/d2/a5"
put_template 4  "b4/cd/dd"
put_template 5  "d4/b8/ce"
put_template 6  "a8/da/d0"
put_template 7  "e3/e9/db"
put_template 8  "b7/bf/bc"
put_template 9  "ec/c6/ba"
put_template 10 "d2/e0/b6"
put_template 11 "ee/de/bd"
put_template 12 "c8/db/e6"
put_template 13 "e0/cb/db"
put_template 14 "bf/e4/dd"
put_template 15 "eb/ef/e5"

color_foreground="ef/ea/dd"
color_background="0c/55/3e"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efeadd"
  put_template_custom Ph "0c553e"
  put_template_custom Pi "ebefe5"
  put_template_custom Pj "39735e"
  put_template_custom Pk "efeadd"
  put_template_custom Pl "e8d2a5"
  put_template_custom Pm "0c553e"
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
