#!/bin/sh
# Inside the Cabins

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
put_template 0  "29/25/1e"
put_template 1  "48/21/1c"
put_template 2  "1b/31/1e"
put_template 3  "3d/28/0e"
put_template 4  "1a/2d/45"
put_template 5  "3b/25/3a"
put_template 6  "14/30/33"
put_template 7  "33/2b/23"
put_template 8  "1e/1b/16"
put_template 9  "35/18/14"
put_template 10 "14/24/16"
put_template 11 "2d/1d/0a"
put_template 12 "13/21/32"
put_template 13 "2b/1b/2a"
put_template 14 "0f/23/25"
put_template 15 "25/1f/1a"

color_foreground="23/2b/24"
color_background="a4/93/7b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "232b24"
  put_template_custom Ph "a4937b"
  put_template_custom Pi "251f1a"
  put_template_custom Pj "1b311e"
  put_template_custom Pk "fefeff"
  put_template_custom Pl "3d280e"
  put_template_custom Pm "a4937b"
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
