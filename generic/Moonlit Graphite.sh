#!/bin/sh
# Moonlit Graphite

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
put_template 0  "b3/ba/ba"
put_template 1  "e2/ab/ac"
put_template 2  "b4/cb/a5"
put_template 3  "e1/c8/91"
put_template 4  "a4/c2/e2"
put_template 5  "ca/b3/dd"
put_template 6  "9a/d1/ca"
put_template 7  "c5/c9/c0"
put_template 8  "c5/cb/cb"
put_template 9  "e9/bf/c0"
put_template 10 "c6/d7/bb"
put_template 11 "e8/d5/ab"
put_template 12 "ba/d1/e9"
put_template 13 "d7/c5/e5"
put_template 14 "b2/dc/d7"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="22/2c/37"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "222c37"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "484f56"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "e1c891"
  put_template_custom Pm "222c37"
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
