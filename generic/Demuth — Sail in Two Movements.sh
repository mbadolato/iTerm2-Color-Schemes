#!/bin/sh
# Demuth — Sail in Two Movements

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
put_template 0  "1d/1d/49"
put_template 1  "83/3c/67"
put_template 2  "50/60/76"
put_template 3  "60/57/97"
put_template 4  "1d/43/a2"
put_template 5  "77/49/7f"
put_template 6  "2a/63/94"
put_template 7  "98/9d/bb"
put_template 8  "5b/5e/71"
put_template 9  "80/1e/5f"
put_template 10 "38/51/70"
put_template 11 "51/42/97"
put_template 12 "03/2b/b0"
put_template 13 "71/30/7b"
put_template 14 "01/52/8b"
put_template 15 "c4/ca/ea"

color_foreground="1d/1d/49"
color_background="d4/da/fc"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "1d1d49"
  put_template_custom Ph "d4dafc"
  put_template_custom Pi "12123a"
  put_template_custom Pj "b7c0f5"
  put_template_custom Pk "1d1d49"
  put_template_custom Pl "8a2f5c"
  put_template_custom Pm "d4dafc"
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
