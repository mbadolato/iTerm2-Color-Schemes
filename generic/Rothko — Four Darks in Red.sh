#!/bin/sh
# Rothko — Four Darks in Red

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
put_template 0  "24/0b/08"
put_template 1  "e1/5a/50"
put_template 2  "a7/9d/91"
put_template 3  "e8/af/96"
put_template 4  "a7/79/71"
put_template 5  "c8/78/7b"
put_template 6  "cc/a2/a0"
put_template 7  "cd/b9/b1"
put_template 8  "83/65/60"
put_template 9  "ff/68/5d"
put_template 10 "be/b1/a2"
put_template 11 "ff/c3/a9"
put_template 12 "c5/88/7d"
put_template 13 "ec/82/87"
put_template 14 "ea/b3/b0"
put_template 15 "f6/ec/e8"

color_foreground="e1/d0/cb"
color_background="34/12/0f"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e1d0cb"
  put_template_custom Ph "34120f"
  put_template_custom Pi "f6ece8"
  put_template_custom Pj "622c26"
  put_template_custom Pk "e1d0cb"
  put_template_custom Pl "f0574e"
  put_template_custom Pm "34120f"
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
