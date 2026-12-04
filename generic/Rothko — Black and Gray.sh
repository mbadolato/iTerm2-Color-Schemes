#!/bin/sh
# Rothko — Black and Gray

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
put_template 0  "22/1f/19"
put_template 1  "ab/8b/75"
put_template 2  "a0/9e/99"
put_template 3  "c5/bc/ae"
put_template 4  "7f/94/b1"
put_template 5  "8e/92/9b"
put_template 6  "a0/b0/c1"
put_template 7  "ba/be/c5"
put_template 8  "80/7b/73"
put_template 9  "c7/9c/80"
put_template 10 "b4/b2/ab"
put_template 11 "dc/d1/be"
put_template 12 "8d/a8/cf"
put_template 13 "a1/a6/b2"
put_template 14 "b0/c5/db"
put_template 15 "ed/ee/f2"

color_foreground="d1/d4/da"
color_background="2e/29/22"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d1d4da"
  put_template_custom Ph "2e2922"
  put_template_custom Pi "edeef2"
  put_template_custom Pj "574a33"
  put_template_custom Pk "d1d4da"
  put_template_custom Pl "7c94b7"
  put_template_custom Pm "2e2922"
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
