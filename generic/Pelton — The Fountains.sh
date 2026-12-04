#!/bin/sh
# Pelton — The Fountains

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
put_template 0  "38/4c/4e"
put_template 1  "a9/3f/53"
put_template 2  "53/74/1c"
put_template 3  "80/67/15"
put_template 4  "15/69/9e"
put_template 5  "7b/52/a4"
put_template 6  "17/74/79"
put_template 7  "b0/a9/9d"
put_template 8  "6c/7f/7f"
put_template 9  "8c/2a/3f"
put_template 10 "41/5d/0e"
put_template 11 "6b/55/0f"
put_template 12 "0e/52/7c"
put_template 13 "63/3d/88"
put_template 14 "11/5e/62"
put_template 15 "f9/f5/e5"

color_foreground="2a/42/46"
color_background="f5/ee/ca"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "2a4246"
  put_template_custom Ph "f5eeca"
  put_template_custom Pi "0c292d"
  put_template_custom Pj "bbd7da"
  put_template_custom Pk "2a4246"
  put_template_custom Pl "15699e"
  put_template_custom Pm "f5eeca"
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
