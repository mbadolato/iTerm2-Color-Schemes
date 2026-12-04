#!/bin/sh
# Rothko — No. 4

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
put_template 0  "08/03/0a"
put_template 1  "af/6f/8e"
put_template 2  "af/96/a3"
put_template 3  "cc/b7/be"
put_template 4  "85/74/9a"
put_template 5  "ae/82/a3"
put_template 6  "b3/aa/ba"
put_template 7  "c9/b8/c2"
put_template 8  "68/5b/6b"
put_template 9  "cf/7a/a4"
put_template 10 "c9/a7/b9"
put_template 11 "e5/ca/d3"
put_template 12 "9b/84/b7"
put_template 13 "ca/90/bd"
put_template 14 "c9/bd/d3"
put_template 15 "f4/ec/f1"

color_foreground="dd/d0/d8"
color_background="13/09/15"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ddd0d8"
  put_template_custom Ph "130915"
  put_template_custom Pi "f4ecf1"
  put_template_custom Pj "37223c"
  put_template_custom Pk "ddd0d8"
  put_template_custom Pl "c0789b"
  put_template_custom Pm "130915"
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
