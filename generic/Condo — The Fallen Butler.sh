#!/bin/sh
# Condo — The Fallen Butler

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
put_template 0  "3c/2b/42"
put_template 1  "eb/7e/63"
put_template 2  "88/b2/4b"
put_template 3  "c4/9a/4a"
put_template 4  "7b/a4/d9"
put_template 5  "b5/90/d0"
put_template 6  "74/ad/b0"
put_template 7  "e3/e1/db"
put_template 8  "75/65/7c"
put_template 9  "ff/ad/8d"
put_template 10 "b7/d1/76"
put_template 11 "e2/bf/7d"
put_template 12 "a3/c7/f6"
put_template 13 "d5/b5/ee"
put_template 14 "9e/cf/d1"
put_template 15 "f6/f5/f1"

color_foreground="e3/e1/db"
color_background="22/12/27"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e3e1db"
  put_template_custom Ph "221227"
  put_template_custom Pi "f6f5f1"
  put_template_custom Pj "452e4c"
  put_template_custom Pk "e3e1db"
  put_template_custom Pl "efa187"
  put_template_custom Pm "221227"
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
