#!/bin/sh
# Electric Mayhem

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
put_template 0  "a7/ae/af"
put_template 1  "ff/9e/af"
put_template 2  "b5/e8/94"
put_template 3  "f9/d7/77"
put_template 4  "a3/c7/ff"
put_template 5  "e5/a7/fa"
put_template 6  "80/e2/d8"
put_template 7  "c5/c9/c0"
put_template 8  "bc/c1/c2"
put_template 9  "ff/b5/c2"
put_template 10 "c7/ee/ae"
put_template 11 "fa/e1/98"
put_template 12 "b9/d4/ff"
put_template 13 "eb/bc/fb"
put_template 14 "9e/e9/e1"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="24/17/4b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "24174b"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "493e66"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "f9d777"
  put_template_custom Pm "24174b"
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
