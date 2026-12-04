#!/bin/sh
# The Waterfront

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
put_template 0  "16/23/2a"
put_template 1  "d7/9b/8b"
put_template 2  "af/c4/8d"
put_template 3  "d4/bb/82"
put_template 4  "a4/c2/d5"
put_template 5  "c1/a9/c8"
put_template 6  "8d/bf/ba"
put_template 7  "d0/d4/cc"
put_template 8  "9a/9f/a3"
put_template 9  "e2/b6/aa"
put_template 10 "c5/d4/ac"
put_template 11 "e0/cd/a4"
put_template 12 "bd/d2/e0"
put_template 13 "d2/c0/d7"
put_template 14 "ac/d0/cd"
put_template 15 "dd/e0/da"

color_foreground="ef/ea/dd"
color_background="26/36/3e"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efeadd"
  put_template_custom Ph "26363e"
  put_template_custom Pi "dde0da"
  put_template_custom Pj "4e5a5e"
  put_template_custom Pk "efeadd"
  put_template_custom Pl "d4bb82"
  put_template_custom Pm "26363e"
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
