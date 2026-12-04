#!/bin/sh
# Lilac Paper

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
put_template 0  "41/44/44"
put_template 1  "99/49/5b"
put_template 2  "4b/65/3c"
put_template 3  "80/5e/26"
put_template 4  "42/5d/90"
put_template 5  "80/51/7c"
put_template 6  "31/6b/70"
put_template 7  "54/50/4c"
put_template 8  "31/34/34"
put_template 9  "74/37/45"
put_template 10 "39/4d/2e"
put_template 11 "61/47/1d"
put_template 12 "32/47/6d"
put_template 13 "61/3e/5e"
put_template 14 "25/51/55"
put_template 15 "40/3d/3a"

color_foreground="34/38/3a"
color_background="e9/e3/f1"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "34383a"
  put_template_custom Ph "e9e3f1"
  put_template_custom Pi "403d3a"
  put_template_custom Pj "425d90"
  put_template_custom Pk "ffffff"
  put_template_custom Pl "805e26"
  put_template_custom Pm "e9e3f1"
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
