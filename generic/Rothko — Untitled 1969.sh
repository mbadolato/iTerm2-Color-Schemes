#!/bin/sh
# Rothko — Untitled 1969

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
put_template 0  "01/01/01"
put_template 1  "a5/77/85"
put_template 2  "9e/9e/9e"
put_template 3  "c5/bb/ba"
put_template 4  "79/79/86"
put_template 5  "a3/8a/97"
put_template 6  "ad/ad/b3"
put_template 7  "c1/bc/bd"
put_template 8  "5e/5b/5c"
put_template 9  "c2/86/98"
put_template 10 "b2/b2/b2"
put_template 11 "dd/cf/ce"
put_template 12 "8c/8c/9d"
put_template 13 "bc/9b/ad"
put_template 14 "c1/c1/c9"
put_template 15 "f0/ee/ee"

color_foreground="d7/d3/d4"
color_background="06/05/05"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d7d3d4"
  put_template_custom Ph "060505"
  put_template_custom Pi "f0eeee"
  put_template_custom Pj "2b1b22"
  put_template_custom Pk "d7d3d4"
  put_template_custom Pl "b78090"
  put_template_custom Pm "060505"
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
