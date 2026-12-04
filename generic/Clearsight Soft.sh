#!/bin/sh
# Clearsight Soft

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
put_template 0  "2f/33/39"
put_template 1  "f3/81/63"
put_template 2  "97/d6/a5"
put_template 3  "f0/c4/95"
put_template 4  "70/c6/f6"
put_template 5  "ae/96/ff"
put_template 6  "70/b5/b5"
put_template 7  "9e/a6/ae"
put_template 8  "79/81/8a"
put_template 9  "ff/9a/7f"
put_template 10 "aa/ea/b8"
put_template 11 "ff/d9/b1"
put_template 12 "95/d8/ff"
put_template 13 "bf/af/ff"
put_template 14 "83/c8/c8"
put_template 15 "ce/d3/d9"

color_foreground="ce/d3/d9"
color_background="1c/20/25"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ced3d9"
  put_template_custom Ph "1c2025"
  put_template_custom Pi "ced3d9"
  put_template_custom Pj "2f3d4e"
  put_template_custom Pk "ced3d9"
  put_template_custom Pl "6da3da"
  put_template_custom Pm "1c2025"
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
