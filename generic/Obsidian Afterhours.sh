#!/bin/sh
# Obsidian Afterhours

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
put_template 0  "a1/a9/aa"
put_template 1  "dd/a1/a5"
put_template 2  "b2/cc/a7"
put_template 3  "de/c5/8f"
put_template 4  "a3/bf/e3"
put_template 5  "c5/af/e0"
put_template 6  "98/d0/c5"
put_template 7  "c5/c9/c0"
put_template 8  "b8/be/be"
put_template 9  "e5/b8/bb"
put_template 10 "c4/d8/bc"
put_template 11 "e6/d3/aa"
put_template 12 "b9/ce/ea"
put_template 13 "d3/c2/e7"
put_template 14 "b1/db/d3"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="15/1c/21"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "151c21"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "3d4245"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "dec58f"
  put_template_custom Pm "151c21"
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
