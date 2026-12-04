#!/bin/sh
# De Amaral — Bruma D1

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
put_template 0  "8a/ce/d9"
put_template 1  "33/26/47"
put_template 2  "00/3d/48"
put_template 3  "37/47/57"
put_template 4  "05/17/52"
put_template 5  "24/1a/54"
put_template 6  "00/43/5f"
put_template 7  "2c/37/51"
put_template 8  "1c/56/5e"
put_template 9  "2a/15/47"
put_template 10 "00/30/3a"
put_template 11 "23/3b/54"
put_template 12 "01/00/50"
put_template 13 "1c/00/54"
put_template 14 "00/36/4f"
put_template 15 "05/0c/1f"

color_foreground="11/1e/3b"
color_background="3e/ac/bc"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "111e3b"
  put_template_custom Ph "3eacbc"
  put_template_custom Pi "050c1f"
  put_template_custom Pj "82ccd7"
  put_template_custom Pk "111e3b"
  put_template_custom Pl "152569"
  put_template_custom Pm "3eacbc"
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
