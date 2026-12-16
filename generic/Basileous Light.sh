#!/bin/sh
# Basileous Light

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
put_template 0  "1c/14/15"
put_template 1  "d6/23/4a"
put_template 2  "3f/7d/08"
put_template 3  "94/65/00"
put_template 4  "1c/66/cc"
put_template 5  "c2/28/8a"
put_template 6  "08/7a/75"
put_template 7  "6f/64/66"
put_template 8  "6f/64/66"
put_template 9  "b0/1a/3c"
put_template 10 "33/68/06"
put_template 11 "7a/53/00"
put_template 12 "7c/4d/db"
put_template 13 "a0/1f/72"
put_template 14 "06/64/61"
put_template 15 "3d/31/33"

color_foreground="1c/14/15"
color_background="f8/f3/f3"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "1c1415"
  put_template_custom Ph "f8f3f3"
  put_template_custom Pi "1c1415"
  put_template_custom Pj "f2d0d6"
  put_template_custom Pk "1c1415"
  put_template_custom Pl "d6234a"
  put_template_custom Pm "f8f3f3"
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
