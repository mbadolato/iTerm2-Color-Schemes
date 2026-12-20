#!/bin/sh
# Knurl Malachite Dark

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
put_template 0  "52/52/56"
put_template 1  "ff/5c/59"
put_template 2  "64/bd/65"
put_template 3  "cc/a5/39"
put_template 4  "6e/ac/ff"
put_template 5  "f5/83/c7"
put_template 6  "37/b9/c6"
put_template 7  "d3/d3/d9"
put_template 8  "8e/8e/94"
put_template 9  "ff/5c/59"
put_template 10 "64/bd/65"
put_template 11 "cc/a5/39"
put_template 12 "6e/ac/ff"
put_template 13 "f5/83/c7"
put_template 14 "37/b9/c6"
put_template 15 "ff/ff/ff"

color_foreground="d3/d3/d9"
color_background="16/16/17"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d3d3d9"
  put_template_custom Ph "161617"
  put_template_custom Pi "d3d3d9"
  put_template_custom Pj "123f14"
  put_template_custom Pk "d3d3d9"
  put_template_custom Pl "64bd65"
  put_template_custom Pm "161617"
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
