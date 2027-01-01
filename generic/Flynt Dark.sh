#!/bin/sh
# Flynt Dark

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
put_template 0  "1c/19/16"
put_template 1  "db/5a/49"
put_template 2  "9e/a6/51"
put_template 3  "d5/9c/3a"
put_template 4  "5b/9a/c2"
put_template 5  "b8/74/ab"
put_template 6  "50/a6/9d"
put_template 7  "d8/ce/bc"
put_template 8  "40/3c/38"
put_template 9  "ed/7a/69"
put_template 10 "b1/ba/70"
put_template 11 "e3/b0/60"
put_template 12 "79/b0/d4"
put_template 13 "cc/8e/bf"
put_template 14 "71/bb/b2"
put_template 15 "f5/ed/d8"

color_foreground="d8/ce/bc"
color_background="10/0e/0c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d8cebc"
  put_template_custom Ph "100e0c"
  put_template_custom Pi "f5edd8"
  put_template_custom Pj "322f2b"
  put_template_custom Pk "f5edd8"
  put_template_custom Pl "d59c3a"
  put_template_custom Pm "100e0c"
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
