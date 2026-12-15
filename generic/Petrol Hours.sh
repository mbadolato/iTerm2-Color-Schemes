#!/bin/sh
# Petrol Hours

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
put_template 0  "9c/a4/a5"
put_template 1  "e4/9d/91"
put_template 2  "b5/cc/a0"
put_template 3  "e4/c5/8c"
put_template 4  "a1/c3/e3"
put_template 5  "cd/b0/d8"
put_template 6  "94/d3/c5"
put_template 7  "c5/c9/c0"
put_template 8  "b4/ba/bb"
put_template 9  "ea/b5/ab"
put_template 10 "c7/d8/b7"
put_template 11 "ea/d3/a8"
put_template 12 "b8/d1/ea"
put_template 13 "d9/c3/e1"
put_template 14 "ae/de/d3"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="14/39/41"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "143941"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "3c5a5e"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "e4c58c"
  put_template_custom Pm "143941"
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
