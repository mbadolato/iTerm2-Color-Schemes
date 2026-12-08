#!/bin/sh
# High Ocean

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
put_template 0  "16/21/2b"
put_template 1  "ec/8a/7a"
put_template 2  "9b/cf/86"
put_template 3  "e3/c0/7a"
put_template 4  "78/b2/e8"
put_template 5  "c3/9b/e0"
put_template 6  "6f/cf/c4"
put_template 7  "c9/d1/d8"
put_template 8  "8f/a1/b0"
put_template 9  "f2/a5/96"
put_template 10 "b2/dc/a0"
put_template 11 "ec/d1/97"
put_template 12 "96/c4/ee"
put_template 13 "d3/b3/e6"
put_template 14 "8f/dc/d3"
put_template 15 "f4/f1/ea"

color_foreground="e3/e7/ea"
color_background="1f/2d/3a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e3e7ea"
  put_template_custom Ph "1f2d3a"
  put_template_custom Pi "e3e7ea"
  put_template_custom Pj "3d566a"
  put_template_custom Pk "f4f1ea"
  put_template_custom Pl "e3e7ea"
  put_template_custom Pm "1f2d3a"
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
