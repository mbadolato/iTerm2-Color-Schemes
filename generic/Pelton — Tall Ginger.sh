#!/bin/sh
# Pelton — Tall Ginger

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
put_template 0  "46/25/29"
put_template 1  "e3/64/5c"
put_template 2  "4b/9b/50"
put_template 3  "e1/b7/5c"
put_template 4  "77/9b/c9"
put_template 5  "e2/76/a0"
put_template 6  "77/b3/9e"
put_template 7  "e4/cb/c4"
put_template 8  "8b/6e/57"
put_template 9  "f6/93/70"
put_template 10 "96/ce/9d"
put_template 11 "f4/d8/95"
put_template 12 "9d/bd/e7"
put_template 13 "f7/a0/bf"
put_template 14 "a1/d4/c1"
put_template 15 "fc/f3/ee"

color_foreground="f4/cd/c7"
color_background="35/12/16"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "f4cdc7"
  put_template_custom Ph "351216"
  put_template_custom Pi "fee5de"
  put_template_custom Pj "5e2b2f"
  put_template_custom Pk "f4cdc7"
  put_template_custom Pl "f69370"
  put_template_custom Pm "351216"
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
