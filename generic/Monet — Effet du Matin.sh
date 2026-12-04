#!/bin/sh
# Monet — Effet du Matin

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
put_template 0  "16/11/36"
put_template 1  "cf/80/73"
put_template 2  "7d/a4/7e"
put_template 3  "bf/90/02"
put_template 4  "71/92/f4"
put_template 5  "bf/7f/b9"
put_template 6  "61/a2/c0"
put_template 7  "cb/bb/a9"
put_template 8  "6d/6f/a2"
put_template 9  "f0/aa/9d"
put_template 10 "a7/c8/a7"
put_template 11 "e3/b7/53"
put_template 12 "a2/bc/ff"
put_template 13 "e1/a8/db"
put_template 14 "90/c7/e1"
put_template 15 "f4/e9/dd"

color_foreground="e9/d4/bc"
color_background="26/26/4d"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e9d4bc"
  put_template_custom Ph "26264d"
  put_template_custom Pi "f4e9dd"
  put_template_custom Pj "414076"
  put_template_custom Pk "e9d4bc"
  put_template_custom Pl "f2cd6f"
  put_template_custom Pm "26264d"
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
