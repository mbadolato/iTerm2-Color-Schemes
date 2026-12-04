#!/bin/sh
# Monet — Crépuscule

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
put_template 0  "11/0a/22"
put_template 1  "e6/6e/68"
put_template 2  "a6/a2/66"
put_template 3  "d8/95/3d"
put_template 4  "86/93/d6"
put_template 5  "c6/7b/b6"
put_template 6  "7b/9b/c3"
put_template 7  "d5/bf/b3"
put_template 8  "83/6f/8c"
put_template 9  "ff/99/6a"
put_template 10 "bc/c4/90"
put_template 11 "ef/cc/83"
put_template 12 "c1/b4/ec"
put_template 13 "f2/a3/c1"
put_template 14 "9b/c4/e1"
put_template 15 "f8/ec/e1"

color_foreground="d7/d0/e4"
color_background="34/03/21"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d7d0e4"
  put_template_custom Ph "340321"
  put_template_custom Pi "f8ece1"
  put_template_custom Pj "632d25"
  put_template_custom Pk "d7d0e4"
  put_template_custom Pl "fd9057"
  put_template_custom Pm "340321"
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
