#!/bin/sh
# Tanaka — Thanks Sam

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
put_template 0  "06/0f/3e"
put_template 1  "ff/5b/37"
put_template 2  "66/b2/7c"
put_template 3  "f6/ae/2f"
put_template 4  "5f/8d/f3"
put_template 5  "f4/62/86"
put_template 6  "7c/b7/d6"
put_template 7  "ce/cb/bc"
put_template 8  "6f/87/b1"
put_template 9  "ff/8a/3f"
put_template 10 "8e/d6/90"
put_template 11 "ff/dd/30"
put_template 12 "91/b7/fe"
put_template 13 "ff/8d/9d"
put_template 14 "b6/da/f1"
put_template 15 "f3/f2/ec"

color_foreground="f4/f2/e9"
color_background="0d/21/6a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "f4f2e9"
  put_template_custom Ph "0d216a"
  put_template_custom Pi "f3f2ec"
  put_template_custom Pj "901f17"
  put_template_custom Pk "f4f2e9"
  put_template_custom Pl "ffd335"
  put_template_custom Pm "0d216a"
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
