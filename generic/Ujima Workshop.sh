#!/bin/sh
# Ujima Workshop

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
put_template 0  "e8/ea/ea"
put_template 1  "f9/e5/e1"
put_template 2  "de/ee/da"
put_template 3  "f5/e8/cb"
put_template 4  "e0/eb/f4"
put_template 5  "f2/e6/f1"
put_template 6  "da/ed/ea"
put_template 7  "e8/ea/e6"
put_template 8  "ee/ef/ef"
put_template 9  "fa/eb/e8"
put_template 10 "e6/f2/e3"
put_template 11 "f7/ee/d7"
put_template 12 "e7/f0/f7"
put_template 13 "f5/ec/f4"
put_template 14 "e3/f1/ef"
put_template 15 "ee/ef/ec"

color_foreground="ee/ed/e8"
color_background="a8/4b/31"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "eeede8"
  put_template_custom Ph "a84b31"
  put_template_custom Pi "eeefec"
  put_template_custom Pj "b66b56"
  put_template_custom Pk "eeede8"
  put_template_custom Pl "f5e8cb"
  put_template_custom Pm "a84b31"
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
