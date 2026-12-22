#!/bin/sh
# Overprint Night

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
put_template 0  "5c/54/67"
put_template 1  "ff/a4/b2"
put_template 2  "9e/ce/6a"
put_template 3  "e0/af/68"
put_template 4  "7a/a2/f7"
put_template 5  "bb/9a/f7"
put_template 6  "85/cd/c7"
put_template 7  "df/da/e3"
put_template 8  "89/7e/94"
put_template 9  "fc/b9/c5"
put_template 10 "b6/d8/91"
put_template 11 "e6/c1/8f"
put_template 12 "9c/b8/f6"
put_template 13 "df/bb/fb"
put_template 14 "a4/d7/d4"
put_template 15 "f4/f0/f5"

color_foreground="f4/f0/f5"
color_background="10/0d/16"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "f4f0f5"
  put_template_custom Ph "100d16"
  put_template_custom Pi "f4f0f5"
  put_template_custom Pj "2c2036"
  put_template_custom Pk "f4f0f5"
  put_template_custom Pl "d3a4ff"
  put_template_custom Pm "1a0c26"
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
