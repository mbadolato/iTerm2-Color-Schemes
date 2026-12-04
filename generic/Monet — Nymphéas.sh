#!/bin/sh
# Monet — Nymphéas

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
put_template 0  "0c/13/31"
put_template 1  "ce/7e/84"
put_template 2  "2e/b2/7a"
put_template 3  "a5/9a/56"
put_template 4  "63/9b/e1"
put_template 5  "c0/77/d1"
put_template 6  "56/a7/b0"
put_template 7  "ad/c1/cf"
put_template 8  "4a/79/a0"
put_template 9  "ef/a8/ac"
put_template 10 "72/d5/a3"
put_template 11 "c9/bf/86"
put_template 12 "91/c1/ff"
put_template 13 "e2/a2/f1"
put_template 14 "88/cb/d3"
put_template 15 "e0/ed/f8"

color_foreground="dd/ce/e1"
color_background="05/29/42"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ddcee1"
  put_template_custom Ph "052942"
  put_template_custom Pi "e0edf8"
  put_template_custom Pj "13466b"
  put_template_custom Pk "ddcee1"
  put_template_custom Pl "f6a9cd"
  put_template_custom Pm "052942"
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
