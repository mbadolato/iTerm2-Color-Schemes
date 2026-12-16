#!/bin/sh
# Olive Grove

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
put_template 0  "a7/ae/af"
put_template 1  "e3/aa/9f"
put_template 2  "c2/d2/ac"
put_template 3  "e7/cf/9d"
put_template 4  "b3/c9/e3"
put_template 5  "d7/bf/df"
put_template 6  "ab/d8/cc"
put_template 7  "c5/c9/c0"
put_template 8  "bc/c1/c2"
put_template 9  "ea/be/b6"
put_template 10 "d1/dd/c0"
put_template 11 "ed/db/b5"
put_template 12 "c5/d6/ea"
put_template 13 "e1/ce/e7"
put_template 14 "bf/e1/d8"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="3b/41/2d"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "3b412d"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "5c604e"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "e7cf9d"
  put_template_custom Pm "3b412d"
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
