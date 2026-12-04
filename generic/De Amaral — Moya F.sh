#!/bin/sh
# De Amaral — Moya F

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
put_template 0  "00/0a/00"
put_template 1  "74/91/56"
put_template 2  "5a/b7/57"
put_template 3  "ab/c7/a2"
put_template 4  "43/8c/60"
put_template 5  "89/97/89"
put_template 6  "8f/bb/97"
put_template 7  "b1/c4/b2"
put_template 8  "53/67/53"
put_template 9  "81/a8/57"
put_template 10 "4f/d2/4d"
put_template 11 "ba/df/ad"
put_template 12 "3e/a5/6a"
put_template 13 "9a/ac/9b"
put_template 14 "98/d4/a4"
put_template 15 "e8/f1/e9"

color_foreground="ca/d9/cb"
color_background="00/15/01"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "cad9cb"
  put_template_custom Ph "001501"
  put_template_custom Pi "e8f1e9"
  put_template_custom Pj "0d3812"
  put_template_custom Pk "cad9cb"
  put_template_custom Pl "47ab44"
  put_template_custom Pm "001501"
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
