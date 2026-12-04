#!/bin/sh
# De Amaral — Nébula 8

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
put_template 0  "00/06/07"
put_template 1  "88/87/7c"
put_template 2  "63/b3/76"
put_template 3  "b8/c7/7c"
put_template 4  "1d/85/b0"
put_template 5  "7a/9b/8e"
put_template 6  "53/c1/c7"
put_template 7  "ad/c4/be"
put_template 8  "51/63/65"
put_template 9  "9d/9b/8d"
put_template 10 "5d/ce/7b"
put_template 11 "cb/df/78"
put_template 12 "00/9a/d0"
put_template 13 "86/b1/a1"
put_template 14 "31/db/e4"
put_template 15 "e6/f1/ef"

color_foreground="c7/d9/d5"
color_background="02/0f/11"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "c7d9d5"
  put_template_custom Ph "020f11"
  put_template_custom Pi "e6f1ef"
  put_template_custom Pj "023135"
  put_template_custom Pk "c7d9d5"
  put_template_custom Pl "00a6ad"
  put_template_custom Pm "020f11"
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
