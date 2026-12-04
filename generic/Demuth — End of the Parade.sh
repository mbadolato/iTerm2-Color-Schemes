#!/bin/sh
# Demuth — End of the Parade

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
put_template 0  "1e/1d/17"
put_template 1  "99/4f/44"
put_template 2  "67/65/4b"
put_template 3  "86/64/26"
put_template 4  "4b/60/85"
put_template 5  "94/59/64"
put_template 6  "5d/6b/7b"
put_template 7  "ab/af/b7"
put_template 8  "71/69/5d"
put_template 9  "97/34/28"
put_template 10 "5a/57/2e"
put_template 11 "77/53/02"
put_template 12 "36/51/84"
put_template 13 "90/3f/52"
put_template 14 "45/5b/73"
put_template 15 "d9/dc/e3"

color_foreground="1e/1d/17"
color_background="e9/ed/f4"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "1e1d17"
  put_template_custom Ph "e9edf4"
  put_template_custom Pi "12110c"
  put_template_custom Pj "d4d9e8"
  put_template_custom Pk "1e1d17"
  put_template_custom Pl "a8483e"
  put_template_custom Pm "e9edf4"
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
