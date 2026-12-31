#!/bin/sh
# Saffron Sunday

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
put_template 1  "96/3b/4a"
put_template 2  "46/61/3a"
put_template 3  "80/50/1c"
put_template 4  "35/5d/85"
put_template 5  "79/4d/7e"
put_template 6  "24/63/69"
put_template 7  "54/50/4c"
put_template 8  "31/34/34"
put_template 9  "72/2d/38"
put_template 10 "35/4a/2c"
put_template 11 "61/3d/15"
put_template 12 "28/47/65"
put_template 13 "5c/3b/60"
put_template 14 "1b/4b/50"
put_template 15 "40/3d/3a"

color_foreground="34/38/3a"
color_background="f0/d6/a4"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "34383a"
  put_template_custom Ph "f0d6a4"
  put_template_custom Pi "403d3a"
  put_template_custom Pj "355d85"
  put_template_custom Pk "ffffff"
  put_template_custom Pl "80501c"
  put_template_custom Pm "f0d6a4"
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
