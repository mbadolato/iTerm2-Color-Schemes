#!/bin/sh
# Demuth — Calla Lilies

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
put_template 0  "02/12/26"
put_template 1  "d3/8f/66"
put_template 2  "80/b9/73"
put_template 3  "e1/bd/53"
put_template 4  "59/92/d7"
put_template 5  "99/9b/d6"
put_template 6  "77/c2/af"
put_template 7  "cf/cd/b8"
put_template 8  "5e/77/91"
put_template 9  "eb/af/85"
put_template 10 "aa/dc/8b"
put_template 11 "f5/da/7a"
put_template 12 "7f/b6/ee"
put_template 13 "b7/b8/ed"
put_template 14 "99/de/ca"
put_template 15 "f7/f4/e2"

color_foreground="e8/e5/cf"
color_background="03/1d/3a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e8e5cf"
  put_template_custom Ph "031d3a"
  put_template_custom Pi "f7f4e2"
  put_template_custom Pj "184470"
  put_template_custom Pk "e8e5cf"
  put_template_custom Pl "e0b83a"
  put_template_custom Pm "031d3a"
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
